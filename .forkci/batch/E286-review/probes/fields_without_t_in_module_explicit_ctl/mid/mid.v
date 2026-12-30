module mid

pub interface Named {
	name() string
}

pub struct Item {
pub mut:
	n int
}

pub struct G[T] {
pub mut:
	a      T
	tag    Named
	change fn (mut Item) = unsafe { nil }
	items  map[string]Item
	list   map[string][]T
}
