module tools

pub const zz_act = work

pub struct Pos {
pub mut:
	x int
}

pub fn work(mut c Pos) int {
	c.x++
	return c.x
}

pub fn run() {
	mut c := Pos{}
	zz_act(mut c)
	println(zz_act(mut c))
}
