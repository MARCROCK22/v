module tools

pub const push = work

pub fn work(a int, b f64, s string) string {
	return '${a}|${b}|${s}'
}

pub fn run() {
	println(push(1, 2, 'x'))
}
