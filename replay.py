#!/usr/bin/env python3
"""Rebuild the verified A251419 archive with the pinned public dependencies."""
from pathlib import Path as P
import json,os,re,subprocess as sp,sys,tarfile,time,hashlib,argparse
p=argparse.ArgumentParser();p.add_argument('manifest',type=P);p.add_argument('dest',type=P);p.add_argument('--target',default='WagonTheorem');args=p.parse_args()
cg=P('/sys/fs/cgroup')/P('/proc/self/cgroup').read_text().split('::')[-1].strip().lstrip('/');mem=(cg/'memory.max').read_text().strip();sw=(cg/'memory.swap.max').read_text().strip();cpu=(cg/'cpu.max').read_text().split();assert mem!='max' and int(mem)<=6*2**30 and sw=='0' and cpu[0]!='max' and int(cpu[0])<=2*int(cpu[1]);print('cgroup',mem,sw,cpu,flush=True)
fc=P(os.environ['A251419_FC']).resolve();caps={'fc':'9097e2f90e66d2f6244209cb1c07f7120d17ec53','mathlib':'0df444a360eaa60ab8c11dca51a86af692955474'}
for name,base in [('fc',fc),('mathlib',fc/'.lake/packages/mathlib')]:assert sp.check_output(['git','-C',base,'rev-parse','HEAD'],text=True).strip()==caps[name]
manifest=args.manifest.resolve();mf=json.loads(manifest.read_text());sha=lambda b:hashlib.sha256(b).hexdigest();decs={r['module']:r for r in mf['closure']};assert len(decs)==mf['modules'] and sum(r['bytes'] for r in decs.values())==mf['raw_bytes'];assert args.target in decs
need=set()
def add(m):
 if m in need:return
 need.add(m)
 for d in decs[m]['imports']:
  if d in decs:add(d)
  else:assert d in mf['external']
add(args.target);out=args.dest.resolve();out.mkdir(mode=0o700);assert not list(out.iterdir())
archive=manifest.with_name(manifest.stem+'.tar.xz');start=time.monotonic();env=dict(os.environ,LEAN_PATH=str(out),LEAN_NUM_THREADS='1');env['PATH']=str(P.home()/'.elan/bin')+':'+env['PATH'];delkeys=['LEAN_SRC_PATH'];[env.pop(k,None) for k in delkeys];pins=sp.check_output(['lake','env','lean','--version'],env=env,cwd=fc,text=True).strip();assert '4.33.1' in pins and '819816b2e0a3' in pins; print(pins,flush=True)
paths=[P(x) for x in sp.check_output(['lake','env','printenv','LEAN_PATH'],cwd=fc,env=env,text=True).strip().split(':')];assert paths[-1]==out and not any((d/(m+'.olean')).is_file() for d in paths[:-1] for m in decs), 'private import shadowed'
assert sha(manifest.read_bytes())=='1b15c99335db84a39cebc57540b872d03aad937bfd72a51973a6093f35cba419' and sha(archive.read_bytes())=='823180e79dbf2ed7739cc07246523ee87da61f87fdd7fd298f66d77009d98696'
with tarfile.open(archive,'r:xz') as tf:
 assert len(tf.getmembers())==len(decs); done=set(); results=[]
 for r in mf['closure']:
  m=r['module'];assert re.fullmatch('[a-zA-Z][a-zA-Z0-9_]*',m);f=m+'.lean';b=tf.extractfile(f).read();assert len(b)==r['bytes'] and sha(b)==r['sha256']
  if m not in need:continue
  assert all(d in done or d not in decs for d in r['imports']); (out/f).write_bytes(b);t=time.monotonic()
  with (out/(m+'.log')).open('w') as log:sp.run(['lake','env','lean','-j1','--root='+str(out),'-o',out/(m+'.olean'),out/f],cwd=fc,env=env,stdout=log,stderr=sp.STDOUT,check=True)
  done.add(m);results.append([m,round(time.monotonic()-t,2)]);print('checked',m,flush=True)
assert done==need
if args.target==mf['root']:
 log=(out/(args.target+'.log')).read_text(); expected={'formula','ordinary','all_values','generating_function'};hits=re.findall(r"'WagonTheorem\.(\w+)' depends on axioms: \[([^\]]*)\]",log);assert set(t for t,s in hits)==expected and all(set(s.split(', '))<={'propext','Classical.choice','Quot.sound'} for t,s in hits),(hits,expected)
rc={'target':args.target,'manifest_sha256':sha(manifest.read_bytes()),'archive_sha256':sha(archive.read_bytes()),'pins':caps,'lean':pins,'checked':results,'wall':round(time.monotonic()-start,2),'cgroup_peak':int((cg/'memory.peak').read_text()),'official_checker':False};(out/'receipt.json').write_text(json.dumps(rc,indent=1)+'\n');print(json.dumps(rc),flush=True)
