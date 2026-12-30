module tools

pub const push = work

pub struct Pos {
pub:
	x int
}

pub fn work(p &Pos, by int) int {
	return p.x + by
}

pub fn run() {
	p := &Pos{
		x: 3
	}
	println(push(p, 2))
	q := Pos{
		x: 1
	}
	println(push(&q, 1))
}
