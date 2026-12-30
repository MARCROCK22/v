module tools

pub const zz_act = work

pub fn work(n int) !int {
	return if n > 0 { n } else { error('low') }
}

pub fn run() {
	println(zz_act(2) or { 0 })
	println(zz_act(-1) or { 0 })
}
