module tools

pub const zz_act = work

pub fn work(a []int, n int) []int {
	mut b := a.clone()
	b << n
	return b
}

pub fn run() {
	a := [1]
	println(zz_act(a, 2))
	println(zz_act([3], 4))
}
