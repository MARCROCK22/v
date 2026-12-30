module tools

pub const panic = work

pub fn work(n int) int {
	return n + 10
}

pub fn run() {
	println(panic(5))
	x := panic(1 + 2)
	println(x)
}
