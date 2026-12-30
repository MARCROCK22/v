module aaa

pub struct Box {
pub:
	v int
	n int
}

pub fn f() int {
	b := Box{
		v: 1
		n: 2
	}
	return b.n
}
