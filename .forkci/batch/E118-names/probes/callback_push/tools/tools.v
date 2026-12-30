module tools

pub const push = work

pub fn work(f fn (int) int, n int) int {
	return f(n)
}

pub fn run() {
	println(push(fn (n int) int {
		return n * 2
	}, 4))
}
