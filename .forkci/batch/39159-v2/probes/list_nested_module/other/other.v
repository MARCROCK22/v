module other

pub struct Box[T] {
pub:
	v T
	t string
}

pub fn f() string {
	l := [[Box[int]{ v: 4, t: 'a' }]]
	return '${l[0][0].v} ${l[0][0].t}'
}
