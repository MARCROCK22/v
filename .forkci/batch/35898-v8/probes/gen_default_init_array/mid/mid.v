module mid

import aaa { Real }

pub struct G[T] {
pub mut:
	t T
	l []Real = []Real{len: 2, init: Real{}}
}
