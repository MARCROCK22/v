module other

pub struct Box[A, B] {
pub:
	a A
	b B
	l []A = []A{len: 1}
	r []B = []B{len: 2}
}

pub fn f() string {
	b := Box[int, string]{}
	return '${b.l} ${b.r} ${b.a} ${b.b.len}'
}
