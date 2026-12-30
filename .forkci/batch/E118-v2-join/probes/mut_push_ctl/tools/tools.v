module tools

pub const zz_act = work

pub fn work(mut a []int, n int) {
	a << n
}

pub fn run() {
	mut a := [1]
	zz_act(mut a, 2)
	println(a)
}
