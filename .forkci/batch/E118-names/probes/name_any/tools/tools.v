module tools

pub const any = work

pub fn work(n int) int {
	return n + 10
}

pub fn run() {
	println(any(5))
	x := any(1 + 2)
	println(x)
}
