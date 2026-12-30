module tools

pub const zz_act = work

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
	println(zz_act(p, 2))
	q := Pos{
		x: 1
	}
	println(zz_act(&q, 1))
}
