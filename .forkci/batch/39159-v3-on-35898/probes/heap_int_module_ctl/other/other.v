module other

pub struct Box[T] {
pub:
	v T
	t string
}

pub fn f() string {
	b := &Box[int]{ v: 4, t: 'a' }
	return '${b.v} ${b.t}'
}
