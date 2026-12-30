module other

pub struct Box[T] {
pub:
	v T
	t string
}

pub fn f() string {
	l := [Box[int]{ v: 4, t: 'a' }]
	b := l[0]
	return '${b.v} ${b.t}'
}
