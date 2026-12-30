module tools

pub const push = work

pub fn work(s string, n int) string {
	return '${s}${n}'
}

pub fn run() {
	println(push('a', 2))
}
