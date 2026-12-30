module other

pub struct Box[T] {
pub:
	v T
	t string
}

pub fn make[T]() &T {
	return &T{}
}

pub fn own() string {
	b := Box[int]{ v: 5, t: 'o' }
	return '${b.v} ${b.t}'
}
