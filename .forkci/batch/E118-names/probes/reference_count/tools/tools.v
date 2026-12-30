module tools

pub const count = work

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
	println(count(p, 2))
	q := Pos{
		x: 1
	}
	println(count(&q, 1))
}
