pub struct Circle {
pub:
	r int = 7
	q int = 8
}

pub struct Box {
pub mut:
	k int
	v [2]Circle = [2]Circle{}
}

fn main() {
	mut b := Box{}
	println(b.v[1].q)
}
