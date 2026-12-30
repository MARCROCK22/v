module other

pub struct Box[T] {
pub:
	v T
	t string
}

pub fn f() string {
	b := &Box[Box[int]]{ v: Box[int]{ v: 4, t: 'i' }, t: 'a' }
	return '${b.v.v} ${b.t}'
}
