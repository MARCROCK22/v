module tools

pub const push = work

pub fn work(v ?int) int {
	return v or { 9 }
}

pub fn run() {
	println(push(1))
	println(push(none))
}
