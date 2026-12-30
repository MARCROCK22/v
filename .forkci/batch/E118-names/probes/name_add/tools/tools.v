module tools

pub const add = work

pub fn work(n int) int {
	return n + 10
}

pub fn run() {
	println(add(5))
	x := add(1 + 2)
	println(x)
}
