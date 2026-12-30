module tools

pub const count = work

pub fn work(f fn (int) int, n int) int {
	return f(n)
}

pub fn run() {
	println(count(fn (n int) int {
		return n * 2
	}, 4))
}
