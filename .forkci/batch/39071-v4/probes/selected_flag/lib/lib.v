module lib

import value { Perm }

pub fn f() string {
	p := Perm.read | Perm.write
	mut q := Perm.read
	q.set(.write)
	q.clear(.read)
	return '${int(p)} ${p.has(.write)} ${int(Perm.write)} ${int(q)}'
}
