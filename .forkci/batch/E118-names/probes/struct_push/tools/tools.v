module tools

pub const push = work

pub struct Pos {
pub:
	x int
}

pub fn work(p Pos, by int) int {
	return p.x + by
}

pub fn run() {
	p := Pos{
		x: 3
	}
	println(push(p, 2))
	println(push(Pos{ x: 1 }, 1))
}
