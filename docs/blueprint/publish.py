from pathlib import Path
from markdown_it import MarkdownIt
import re,os,zipfile
os.chdir(Path(__file__).resolve().parent)
md=MarkdownIt('commonmark',{'html':False}).enable('table')
def links(s):return re.sub(r'href="([^"]+?)\.md(?=[#"])',r'href="\1.html',s)
def slug(m):return '<h'+m[1]+' id="'+re.sub('[^a-z0-9_-]+','-',m[2].lower()).strip('-')+'">'+m[2]+'</h'+m[1]+'>'
for f in [*Path('.').glob('*.md'),*Path('pages').glob('*.md'),Path('../reference-analysis/green-cloud.md')]:
 if f.name=='data-intro.md':continue
 root='../blueprint/' if '..' in f.parts else '../' if 'pages' in f.parts else ''
 body=links(md.render(f.read_text(encoding='utf-8-sig')))
 body=re.sub(r'<h([123])>(.*?)</h\1>',slug,body)
 body=body.replace('<table>','<div><table>').replace('</table>','</table></div>')
 header='<a href="'+root+'README.html">Guide</a>　<a href="'+root+'index.html">Page explorer</a>'
 f.with_suffix('.html').write_text('''<!doctype html><html lang="en"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Codex · '''+f.stem+'''</title><style>body{font:16px/1.6 "Segoe UI",sans-serif;color:#182b42;margin:30px auto;padding:0 5%;max-width:1080px}a{color:#006665}h1,h2,h3{line-height:1.2;scroll-margin:20px}h2{margin-top:44px;color:#12436a}p,li{max-width:82ch}div,pre{overflow:auto}table{border-collapse:collapse;width:100%;font-size:15px}td,th{padding:10px;text-align:left;border:1px solid #d8e4ed;vertical-align:top}th,pre{background:#edf5fa}pre{padding:18px}code{overflow-wrap:anywhere}tr:nth-child(even){background:#f6fafb}@media print{div,pre{overflow:visible}pre{white-space:pre-wrap}tr{break-inside:avoid}}</style>'''+header+body+header+'</html>',encoding='utf8')
Path('index.html').write_text(links(Path('index.html').read_text(encoding='utf8')),encoding='utf8')
files=[p for p in [*Path('.').glob('*'),*Path('pages').glob('*'),Path('../reference-analysis/green-cloud.md'),Path('../reference-analysis/green-cloud.html')] if p.is_file() and p.suffix in ['.py','.sql','.csv','.html','.txt','.md'] and p.name!='viewer.html']
for p in files:
 if p.suffix=='.html':
  for link,anchor in re.findall('href="([^"#]+)(?:#([^"]*))?"',p.read_text(encoding='utf8')):
   if "'" in link+anchor:continue
   if link.startswith('https://'):continue
   dest=p.parent/link
   assert dest.exists(),(p,link)
   if anchor and dest.name=='index.html':assert ('"ID": "'+anchor+'"') in dest.read_text(encoding='utf8')
   elif anchor:assert 'id="'+anchor+'"' in dest.read_text(encoding='utf8'),(p,link,anchor)
with zipfile.ZipFile('../Codex-commerce-handbook.zip','w',zipfile.ZIP_DEFLATED) as z:
 for p in files+[Path('viewer.html')]:z.write(p,p.resolve().relative_to(Path.cwd().parent))
with zipfile.ZipFile('../Codex-commerce-handbook.zip') as z:assert not z.testzip()
print('Checked links and archive',len(files)+1)



