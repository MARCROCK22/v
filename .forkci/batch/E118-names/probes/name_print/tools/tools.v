module tools

pub const print = work

pub fn work(n int) int {
	return n + 10
}

pub fn run() {
	println(print(5))
	x := print(1 + 2)
	println(x)
}
