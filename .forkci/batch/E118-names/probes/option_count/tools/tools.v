module tools

pub const count = work

pub fn work(v ?int) int {
	return v or { 9 }
}

pub fn run() {
	println(count(1))
	println(count(none))
}
