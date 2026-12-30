module calc

pub const act = work

pub struct Counter {
pub mut:
	n int
	items []int
}

pub fn work(mut c Counter, by int) int {
	c.n += by
	return c.n
}

pub fn run() {
	act2 := act
	mut c := &Counter{}
	act2(mut c, 2)
	println(act2(mut c, 3))
	println(c.n)
}
