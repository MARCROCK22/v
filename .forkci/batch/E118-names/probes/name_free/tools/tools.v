module tools

pub const free = work

pub fn work(n int) int {
	return n + 10
}

pub fn run() {
	println(free(5))
	x := free(1 + 2)
	println(x)
}
