module tools

pub const push = work

pub fn work(n int) int {
	return n + 10
}

pub fn run() {
	println(push(5))
	x := push(1 + 2)
	println(x)
}
