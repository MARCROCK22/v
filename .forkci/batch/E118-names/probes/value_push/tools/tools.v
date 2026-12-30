module tools

pub const push = work

pub fn work(n int) int {
	return n + 10
}

pub fn run() {
	f := push
	println(f(5))
	println([1, 2].map(push(it)))
}
