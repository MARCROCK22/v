module tools

pub const count = fn (n int) int {
	return n + 10
}


pub fn run() {
	println(count(5))
}
