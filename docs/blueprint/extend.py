def add_pages(rows, read, write, patterns, models):
    by_id={r['ID']:r for r in rows}
    md='# Proposed additions to the merchant portal\n\n[Research and attribution](../research.md) · [Channel workflows](../channels.md) · [Handbook](../README.md)\n\nThese are new Codex proposals. P1 is the first channel pilot, P2 follows operational validation, P3 requires further domain research. The tables shown are existing dependencies. Additional storage is described in the channel guide.\n'
    for line in read('extensions.txt').splitlines():
        key,title,priority,owner,pattern,refs,tables,fields,flow,test=line.split('|')
        assert key not in by_id and all(k in by_id for k in refs.split()) and set(tables.split())<=models.keys()
        ev='Codex proposal. Related audit IDs '+refs+'. See the research register for source limitations.'
        rows.append(dict(ID=key,Module='Extensions',Path='Proposed additions / '+priority,Page=title,Evidence='Proposed',Observed=ev,Owner=owner,Pattern=pattern,Layout=patterns[pattern],Fields=fields,Entities=tables,ReadPermission='extensions.'+key+'.read',Route='/admin/extensions/'+key,Check=test,Suggestion=flow))
        md+=f'\n## {key} · {title}\n\n{priority} · {owner} · [{pattern}](../ui.md#{pattern.lower()}) · [Open specification](../index.html#{key})\n\n{flow}\n\n- Fields — {fields}\n- Existing data dependencies — {tables}\n- Related audit IDs — {refs}\n- Acceptance — {test}.\n'
    write('pages/extensions.md',md)
    assert len(set(r['ID'] for r in rows))==len(rows)

