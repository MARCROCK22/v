module tools

pub const last = work

pub fn work(n int) int {
	return n + 10
}

pub fn run() {
	println(last(5))
	x := last(1 + 2)
	println(x)
}
