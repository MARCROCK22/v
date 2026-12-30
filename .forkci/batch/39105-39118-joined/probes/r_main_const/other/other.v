module other

import cache

pub fn run() int {
	return cache.clear('text')
}

pub fn gen[T](x T) string {
	return '${x} ${cache.clear('text')} ${cache.len()}'
}

pub struct D {
pub:
	n int = cache.clear('dflt')
}

pub const c = cache.clear('const init')
