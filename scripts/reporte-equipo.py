#!/usr/bin/env python3
"""Genera REPORTE-EQUIPO.md con el estado de cada integrante, leyendo GitHub en vivo.

Uso (desde la raíz de nous-setup, con `gh auth login` hecho):
    python3 scripts/reporte-equipo.py

Muestra por persona: qué está haciendo, qué le falta, de quién depende,
a quién tiene esperando, ramas y PRs abiertos y su última actividad.
Las dependencias salen de la línea "Necesita antes:" de cada issue.
"""
import json, re, subprocess, sys
from collections import defaultdict
from datetime import datetime, timezone
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
ORG = re.search(r'ORG="([^"]+)"', (ROOT / 'config/org.env').read_text()).group(1)
REPOS = ['nous-docs', 'nous-infra', 'nous-api-core', 'nous-web', 'nous-notifications', 'nous-recommender']
PEOPLE = [  # (usuario, código, rol)
    ('ChrisOnfroy', 'CS-1', 'Base de la API y autenticación (C#)'),
    ('KevinGo24', 'CS-2', 'Catálogo y búsqueda (C#)'),
    ('juanjo2409', 'CS-3', 'Universidades y portal (C#)'),
    ('rodriguezvjhona-droid', 'ND-1', 'Web del estudiante (Next.js)'),
    ('IsaacRG5', 'JV-1', 'Test vocacional (Java)'),
    ('leonardo-200224', 'LP', 'Líder, Azure, notificaciones y portal (Node)'),
]
ORDER = {'En progreso': 0, 'En revisión': 1, 'Por hacer': 2, 'Backlog': 3, None: 4, 'Hecho': 5}


def gh(*args):
    r = subprocess.run(['gh', *args], capture_output=True, text=True)
    if r.returncode:
        sys.exit(f'Error llamando a gh {" ".join(args[:3])}: {r.stderr.strip()}')
    return json.loads(r.stdout) if r.stdout.strip() else None


def project_items():
    q = '''query($org:String!,$cursor:String){organization(login:$org){projectV2(number:1){items(first:100,after:$cursor){
      pageInfo{hasNextPage endCursor}
      nodes{fieldValueByName(name:"Status"){... on ProjectV2ItemFieldSingleSelectValue{name}}
        content{... on Issue{number title state url body repository{name} milestone{title}
          assignees(first:10){nodes{login}}}}}}}}}'''
    out, cursor = [], None
    while True:
        args = ['api', 'graphql', '-f', f'query={q}', '-f', f'org={ORG}']
        if cursor:
            args += ['-f', f'cursor={cursor}']
        page = gh(*args)['data']['organization']['projectV2']['items']
        out += [n for n in page['nodes'] if n['content']]
        if not page['pageInfo']['hasNextPage']:
            return out
        cursor = page['pageInfo']['endCursor']


def refs(text, repo):
    """Extrae referencias a issues de una línea: org/repo#n y #n (mismo repo que el anterior)."""
    found, cur = [], repo
    for m in re.finditer(r'(?:%s/([\w.-]+))?#(\d+)' % re.escape(ORG), text):
        if m.group(1):
            cur = m.group(1)
        found.append((cur, int(m.group(2))))
    return found


def days_ago(iso):
    d = datetime.now(timezone.utc) - datetime.fromisoformat(iso.replace('Z', '+00:00'))
    return 'hoy' if d.days == 0 else f'hace {d.days} día{"s" if d.days > 1 else ""}'


def main():
    items = project_items()
    issues = {}
    for it in items:
        c = it['content']
        status = (it['fieldValueByName'] or {}).get('name')
        if c['state'] == 'CLOSED':
            status = 'Hecho'
        key = (c['repository']['name'], c['number'])
        need = []
        for line in (c['body'] or '').splitlines():
            if 'Necesita antes' in line:
                need = [r for r in refs(line, key[0]) if r != key]
        issues[key] = dict(key=key, title=c['title'], status=status, url=c['url'],
                           sprint=(c['milestone'] or {}).get('title', '-'),
                           who=[a['login'] for a in c['assignees']['nodes']], need=need)

    waiting = defaultdict(list)  # issue -> issues abiertos que lo necesitan
    for i in issues.values():
        if i['status'] != 'Hecho':
            for n in i['need']:
                if n in issues:
                    waiting[n].append(i)

    def chain(k):
        """Todas las tareas abiertas que esperan a k, directa o indirectamente."""
        seen, stack = {}, [k]
        while stack:
            for t in waiting.get(stack.pop(), []):
                if t['key'] not in seen:
                    seen[t['key']] = t
                    stack.append(t['key'])
        return list(seen.values())

    # Ramas, PRs y última actividad por persona
    branches, prs, last = defaultdict(list), defaultdict(list), {}
    for repo in REPOS:
        for b in gh('api', f'repos/{ORG}/{repo}/branches', '--paginate') or []:
            if b['name'] in ('main', 'develop'):
                continue
            cm = gh('api', f'repos/{ORG}/{repo}/commits/{b["commit"]["sha"]}')
            login = (cm.get('author') or {}).get('login') or cm['commit']['author']['name']
            date = cm['commit']['author']['date']
            pr = gh('pr', 'list', '-R', f'{ORG}/{repo}', '--head', b['name'], '--state', 'all', '--json', 'number,state')
            branches[login].append(dict(repo=repo, name=b['name'], date=date, pr=pr[0] if pr else None))
            last[login] = max(last.get(login, date), date)
        for p in gh('pr', 'list', '-R', f'{ORG}/{repo}', '--state', 'open', '--json', 'number,title,author,isDraft,url,reviewDecision') or []:
            prs[p['author']['login']].append(dict(repo=repo, **p))

    def link(i):
        return f"[{i['key'][0]}#{i['key'][1]}]({i['url']})"

    def label(k):
        i = issues.get(k)
        if not i:
            return f'{k[0]}#{k[1]}'
        quien = ', '.join(f'@{w}' for w in i['who']) or 'sin asignar'
        return f"{link(i)} ({quien}, {i['status'] or 'sin estado'})"

    now = datetime.now().strftime('%d/%m/%Y %H:%M')
    total = len(issues); hechos = sum(i['status'] == 'Hecho' for i in issues.values())
    L = [f'# Reporte del equipo Nous', '',
         f'Generado el {now} desde GitHub con `python3 scripts/reporte-equipo.py`. **No se edita a mano**: se vuelve a generar.', '',
         f'**Avance general:** {hechos} de {total} tareas terminadas.', '']

    # Cuellos de botella: issues abiertos que tienen a otros esperando
    cuellos = sorted(((k, chain(k)) for k in waiting if issues[k]['status'] != 'Hecho'),
                     key=lambda kv: (-len({w for x in kv[1] for w in x['who']}), -len(kv[1])))
    L += ['## Cuellos de botella (si no avanzan, otros no pueden avanzar)', '',
          '| Tarea | Responsable | Estado | Tiene esperando a (directo o en cadena) | Tareas bloqueadas |', '|---|---|---|---|---|']
    for k, v in cuellos[:10]:
        i = issues[k]
        gente = sorted({w for x in v for w in x['who']} - set(i['who']))
        L.append(f"| {link(i)} {i['title']} | {', '.join('@' + w for w in i['who'])} | {i['status'] or '-'} | "
                 f"{', '.join('@' + g for g in gente) or '-'} | {len(v)} |")
    L.append('')

    L += ['## Resumen por persona', '', '| Persona | En progreso | En revisión | Por hacer | Backlog | Hechas | Ramas | PRs abiertos | Última actividad |',
          '|---|---|---|---|---|---|---|---|---|']
    for u, code, _ in PEOPLE:
        mine = [i for i in issues.values() if u in i['who']]
        c = lambda s: sum(i['status'] == s for i in mine)
        L.append(f"| @{u} ({code}) | {c('En progreso')} | {c('En revisión')} | {c('Por hacer')} | {c('Backlog')} | {c('Hecho')} | "
                 f"{len(branches[u])} | {len(prs[u])} | {days_ago(last[u]) if u in last else 'sin commits en ramas'} |")
    L.append('')

    for u, code, rol in PEOPLE:
        mine = sorted((i for i in issues.values() if u in i['who']), key=lambda i: (ORDER.get(i['status'], 4), i['sprint'], i['key']))
        L += [f'## {code} · @{u} — {rol}', '']
        activos = [i for i in mine if i['status'] in ('En progreso', 'En revisión')]
        L.append('**Está haciendo:** ' + ('; '.join(f"{link(i)} {i['title']} ({i['status']})" for i in activos) or 'nada marcado en progreso'))
        for b in branches[u]:
            pr = f"PR #{b['pr']['number']} ({b['pr']['state'].lower()})" if b['pr'] else '**sin PR abierto**'
            L.append(f"- Rama `{b['name']}` en {b['repo']}, último commit {days_ago(b['date'])}, {pr}")
        for p in prs[u]:
            estado = 'borrador' if p['isDraft'] else (p['reviewDecision'] or 'esperando revisión').lower()
            L.append(f"- PR abierto [{p['repo']}#{p['number']}]({p['url']}) {p['title']} ({estado})")
        L.append('')
        pend = [i for i in mine if i['status'] not in ('Hecho',)]
        if pend:
            L += ['| Tarea | Sprint | Estado | Necesita antes | Tiene esperando a (directo o en cadena) |', '|---|---|---|---|---|']
            for i in pend:
                need = [n for n in i['need'] if issues.get(n, {}).get('status') != 'Hecho']
                w = sorted({x for t in chain(i['key']) for x in t['who']} - {u})
                L.append(f"| {link(i)} {i['title']} | {i['sprint'][:8]} | {i['status'] or '-'} | "
                         f"{'<br>'.join(label(n) for n in need) or 'nada, puede empezar'} | {', '.join('@' + x for x in w) or '-'} |")
            L.append('')
        hechas = [i for i in mine if i['status'] == 'Hecho']
        if hechas:
            L.append('**Terminado:** ' + ', '.join(link(i) for i in hechas))
            L.append('')

    out = ROOT / 'REPORTE-EQUIPO.md'
    out.write_text('\n'.join(L) + '\n')
    print(f'Listo: {out}')


if __name__ == '__main__':
    main()
