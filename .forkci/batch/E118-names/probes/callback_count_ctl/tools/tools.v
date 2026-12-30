module tools

pub const zz_act = work

pub fn work(f fn (int) int, n int) int {
	return f(n)
}

pub fn run() {
	println(zz_act(fn (n int) int {
		return n * 2
	}, 4))
}
