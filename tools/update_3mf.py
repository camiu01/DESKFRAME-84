# SPDX-License-Identifier: CC-BY-SA-4.0
# Copyright (c) 2026 Camiu (https://github.com/camiu01)
# Licensed under Creative Commons Attribution-ShareAlike 4.0 International.
"""DESKFRAME-84 3mf refresher.

Replaces every mesh in minipc.3mf with the matching STL from stl/, keeping
plates, placement, filaments and per-object settings. The logo inlay part of
bezel_q0 gets the same offset as its bezel so the two stay aligned.
Also refreshes the auxiliaries (assembly guide, pictures, BOM).

Usage: python tools/update_3mf.py   (run from the repository root)
"""
import re
import zipfile

PROJECT, STL = 'minipc.3mf', 'stl'
AUX = {
	'Auxiliaries/Assembly Guide/DESKFRAME-84_assembly_guide.pdf': 'DESKFRAME-84_assembly_guide.pdf',
	'Auxiliaries/Model Pictures/front.png': 'docs/images/render_front.png',
	'Auxiliaries/Model Pictures/back.png': 'docs/images/render_back.png',
	'Auxiliaries/Bill of Materials/BOM.txt': 'BOM.txt',
}


def load_stl(path):
	vs = [tuple(map(float, m)) for m in re.findall(r'vertex\s+(\S+)\s+(\S+)\s+(\S+)', open(path).read())]
	uniq, idx = {}, []
	for v in vs:
		idx.append(uniq.setdefault(tuple(round(c, 5) for c in v), len(uniq)))
	tris = [t for t in (idx[i:i + 3] for i in range(0, len(idx), 3)) if len(set(t)) == 3]
	return list(uniq), tris


def mesh_xml(verts, tris, off):
	vx = '\n'.join('     <vertex x="%.5f" y="%.5f" z="%.5f"/>' % (v[0] + off[0], v[1] + off[1], v[2] + off[2]) for v in verts)
	tx = '\n'.join('     <triangle v1="%d" v2="%d" v3="%d"/>' % tuple(t) for t in tris)
	return f'<vertices>\n{vx}\n    </vertices>\n    <triangles>\n{tx}\n    </triangles>'


def bbox(verts):
	return [min(v[i] for v in verts) for i in range(3)], [max(v[i] for v in verts) for i in range(3)]


def main():
	with zipfile.ZipFile(PROJECT) as z:
		files = {n: z.read(n) for n in z.namelist()}
	ms = files['Metadata/model_settings.config'].decode()
	model = files['3D/3dmodel.model'].decode()
	names = {m.group(1): re.search(r'key="name" value="([^"]+)"', m.group(2)).group(1)
		for m in re.finditer(r'<object id="(\d+)">(.*?)</object>', ms, re.S)}
	for oid, name in names.items():
		obj = re.search(r'<object id="%s"[^>]*>.*?</object>' % oid, model, re.S).group(0)
		comps = re.findall(r'<component p:path="([^"]+)" objectid="(\d+)"[^>]*?transform="([^"]+)"', obj)
		# component order follows the part order in model_settings (bezel first, logo inlay second)
		stls = [name, 'logo_inlay.stl'][:len(comps)]
		off = None
		for (path, sub, tf), stl in zip(comps, stls):
			path = path.lstrip('/')
			t = list(map(float, tf.split()[9:12]))
			txt = files[path].decode()
			sobj = re.search(r'<object id="%s"[^>]*>.*?</object>' % sub, txt, re.S).group(0)
			verts, tris = load_stl(f'{STL}/{stl}')
			if off is None:
				# keep the old XY centre and floor so plate placement is untouched
				old = [tuple(map(float, x)) for x in re.findall(r'<vertex x="([^"]+)" y="([^"]+)" z="([^"]+)"', sobj)]
				lo, hi = bbox(old)
				nlo, nhi = bbox(verts)
				off = [(lo[0] + hi[0] - nlo[0] - nhi[0]) / 2 + t[0], (lo[1] + hi[1] - nlo[1] - nhi[1]) / 2 + t[1], lo[2] - nlo[2] + t[2]]
			# later parts (logo inlay) share the first part's STL frame, minus their own component offset
			loc = [off[i] - t[i] for i in range(3)]
			files[path] = txt.replace(sobj, re.sub(r'<vertices>.*?</triangles>', lambda _: mesh_xml(verts, tris, loc), sobj, flags=re.S)).encode()
			if stl == name:
				blk = re.search(r'<object id="%s">.*?</object>' % oid, ms, re.S).group(0)
				ms = ms.replace(blk, re.sub(r'(<metadata face_count=")\d+', r'\g<1>%d' % len(tris), blk, count=1))
				print(f'{name}: {len(tris)} faces')
	files['Metadata/model_settings.config'] = ms.encode()
	for dst, src in AUX.items():
		files[dst] = open(src, 'rb').read()
	with zipfile.ZipFile(PROJECT, 'w', zipfile.ZIP_DEFLATED) as zo:
		for name, data in files.items():
			zo.writestr(name, data)


if __name__ == '__main__':
	main()
