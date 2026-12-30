module other

pub struct Box[T] {
pub:
	v T
	t string
}

pub fn f() string {
	mut l := []Box[int]{}
	l << Box[int]{ v: 4, t: 'a' }
	return '${l[0].v} ${l[0].t}'
}
