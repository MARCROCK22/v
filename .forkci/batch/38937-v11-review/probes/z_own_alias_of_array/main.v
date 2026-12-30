pub struct Circle {
pub:
	r int = 7
	q int = 8
}

pub type Circles = []Circle

pub struct Box {
pub mut:
	k int
	v Circles = Circles{len: 2}
}

fn main() {
	mut b := Box{}
	println(b.v[1].q)
}
