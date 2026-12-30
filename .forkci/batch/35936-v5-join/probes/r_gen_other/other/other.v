module other

import cache

pub struct D {
pub:
	n int = cache.clear('dflt')
	m int = cache.limit
}

pub const c = cache.clear('const init')

pub fn gen[T](x T) string {
	f := cache.clear
	return '${x} ${cache.clear('text')} ${cache.limit} ${f('abc')} ${D{}.n}'
}

pub fn each[T](x T) string {
	mut s := ''
	$for f in T.fields {
		s += '${f.name} ${cache.clear(f.name)} '
	}
	return s
}

pub struct Box[T] {
pub:
	v T
	n int = cache.clear('boxed')
}

pub fn (b Box[T]) get() int {
	return b.n + cache.clear('get')
}
