module tools

pub const count = work

pub fn work(a []int, n int) []int {
	mut b := a.clone()
	b << n
	return b
}

pub fn run() {
	a := [1]
	println(count(a, 2))
	println(count([3], 4))
}
