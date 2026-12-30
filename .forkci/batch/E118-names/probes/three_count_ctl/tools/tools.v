module tools

pub const zz_act = work

pub fn work(a int, b f64, s string) string {
	return '${a}|${b}|${s}'
}

pub fn run() {
	println(zz_act(1, 2, 'x'))
}
