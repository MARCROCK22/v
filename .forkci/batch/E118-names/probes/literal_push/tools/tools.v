module tools

pub const push = fn (n int) int {
	return n + 10
}


pub fn run() {
	println(push(5))
}
