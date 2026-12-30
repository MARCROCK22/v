module tools

pub const exit = work

pub fn work(n int) int {
	return n + 10
}

pub fn run() {
	println(exit(5))
	x := exit(1 + 2)
	println(x)
}
