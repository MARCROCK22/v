module tools

pub const zz_act = work

pub fn work(first int, v ...int) int {
	return first + v.len
}

pub fn run() {
	println(zz_act(1, 2, 3))
	println(zz_act(1))
}
