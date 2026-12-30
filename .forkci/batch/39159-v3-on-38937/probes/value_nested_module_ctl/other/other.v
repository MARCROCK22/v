module other

pub struct Box[T] {
pub:
	v T
	t string
}

pub fn f() string {
	l := [Box[Box[int]]{ v: Box[int]{ v: 4, t: 'i' }, t: 'a' }]
	b := l[0]
	return '${b.v.v} ${b.t}'
}
