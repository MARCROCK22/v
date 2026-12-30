module mid

import deep
import other

pub struct Outer[T] {
pub mut:
	t     T
	inner deep.G[int] = deep.G[int]{}
}

pub fn use() int { return other.Item{}.x }
