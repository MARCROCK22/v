module tools

pub const count = work

pub fn work(n int) int {
	return n + 10
}

pub fn run() {
	f := count
	println(f(5))
	println([1, 2].map(count(it)))
}
