module tools

pub const replace = work

pub fn work(n int) int {
	return n + 10
}

pub fn run() {
	println(replace(5))
	x := replace(1 + 2)
	println(x)
}
