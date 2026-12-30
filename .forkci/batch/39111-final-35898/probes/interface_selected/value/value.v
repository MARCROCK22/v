module value

pub interface Getter[T] {
	get() T
}

pub struct Five {}

pub fn (f Five) get() int {
	return 5
}
