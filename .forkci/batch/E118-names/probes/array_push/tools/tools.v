module tools

pub const push = work

pub fn work(a []int, n int) []int {
	mut b := a.clone()
	b << n
	return b
}

pub fn run() {
	a := [1]
	println(push(a, 2))
	println(push([3], 4))
}
