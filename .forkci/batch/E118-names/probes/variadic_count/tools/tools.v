module tools

pub const count = work

pub fn work(first int, v ...int) int {
	return first + v.len
}

pub fn run() {
	println(count(1, 2, 3))
	println(count(1))
}
