module tools

pub const zz_act = work

pub fn work(n int) int {
	return n + 10
}

pub fn run() {
	f := zz_act
	println(f(5))
	println([1, 2].map(zz_act(it)))
}
