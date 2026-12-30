module aaa

pub enum Size {
	small
	big
}

pub struct Box {
pub:
	v int
	n Size
}

pub fn f() int {
	b := Box{
		v: 1
		n: .big
	}
	return int(b.n)
}
