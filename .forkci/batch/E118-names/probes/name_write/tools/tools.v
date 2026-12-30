module tools

pub const write = work

pub fn work(n int) int {
	return n + 10
}

pub fn run() {
	println(write(5))
	x := write(1 + 2)
	println(x)
}
