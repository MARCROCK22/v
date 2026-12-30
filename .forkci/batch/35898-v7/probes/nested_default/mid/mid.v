module mid

import deep
import other { Item }

pub struct Outer[T] {
pub mut:
	t     T
	inner deep.G[int] = deep.G[int]{}
}

pub fn use() int { return Item{}.x }
