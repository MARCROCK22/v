module tools

pub const clone = work

pub fn work(n int) int {
	return n + 10
}

pub fn run() {
	println(clone(5))
	x := clone(1 + 2)
	println(x)
}
