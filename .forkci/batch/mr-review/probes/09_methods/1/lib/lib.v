module lib

pub fn used() int {
	return 1
}

pub struct Box[T] {
pub:
	value T
}

pub struct Thing {
pub:
	n int
}

pub fn Thing.make() (Thing, int) {
	return Thing{1}, 2
}

pub fn (t Thing) both() (Thing, string) {
	return t, 'x'
}

pub fn (b Box[T]) split() (Box[T], int) {
	return b, 1
}
