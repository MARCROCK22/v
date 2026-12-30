module tools

pub const get = work

pub fn work(n int) int {
	return n + 10
}

pub fn run() {
	println(get(5))
	x := get(1 + 2)
	println(x)
}
