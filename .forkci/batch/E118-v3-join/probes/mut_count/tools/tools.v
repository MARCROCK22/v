module tools

pub const count = work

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
	count(mut c)
	println(count(mut c))
}
