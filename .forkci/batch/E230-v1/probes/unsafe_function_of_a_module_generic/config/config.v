module config

pub struct Limits {
pub mut:
	size int
}

@[unsafe]
pub fn grow[T](item &T) {
	item.size += 5
}
