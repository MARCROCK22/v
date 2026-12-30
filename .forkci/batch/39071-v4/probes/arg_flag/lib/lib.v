module lib

import value { Perm }

pub fn keep(p Perm) Perm {
	return p
}

pub fn f[T](a T, b T) string {
	c := a | b
	return '${c.has(b)} ${int(a)} ${int(c)} ${a} ${int(T.zero())}'
}
