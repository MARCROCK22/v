module tools

pub const push = work

pub fn work(n int) !int {
	return if n > 0 { n } else { error('low') }
}

pub fn run() {
	println(push(2) or { 0 })
	println(push(-1) or { 0 })
}
