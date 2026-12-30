import m

fn main() {
	m.fails() or { println('${err.msg()} ${err.code()}') }
	m.fails_const() or { println('${err.msg()} ${err.code()}') }
}
