module tags

fn same[T](value T) T {
	return value
}

pub struct Tag {
pub:
	n int
}

pub fn (t Tag) name() string {
	return same('tag ${t.n}')
}
