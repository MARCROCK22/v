module other

import cache

const limit = 2

pub struct D {
pub:
	n int = limit
	m int = cache.limit
	c int = cache.clear('dflt')
}

pub fn gen[T](x T) string {
	return '${x} ${limit} ${cache.limit} ${cache.clear('text')}'
}
