module tools

pub const count = work

pub fn work(n int) !int {
	return if n > 0 { n } else { error('low') }
}

pub fn run() {
	println(count(2) or { 0 })
	println(count(-1) or { 0 })
}
