module other

import cache

pub struct Data {
pub:
	m int = cache.limit
	n int = cache.clear('dflt')
}
