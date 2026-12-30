module mid

import aaa { Real }

pub struct G[T] {
pub mut:
	t T
	m map[string]Real = map[string]Real{}
	f [2]Real = [2]Real{init: Real{}}
}
