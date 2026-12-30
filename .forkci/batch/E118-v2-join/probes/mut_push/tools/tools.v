module tools

pub const push = work

pub fn work(mut a []int, n int) {
	a << n
}

pub fn run() {
	mut a := [1]
	push(mut a, 2)
	println(a)
}
