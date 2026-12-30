module tools

pub const push = work

pub fn work(first int, v ...int) int {
	return first + v.len
}

pub fn run() {
	println(push(1, 2, 3))
	println(push(1))
}
