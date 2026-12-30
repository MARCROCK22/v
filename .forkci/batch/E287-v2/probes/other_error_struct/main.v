module main

import tags

fn low() !int {
	return error('low')
}

fn main() {
	low() or { println('${err.msg()} ${tags.count()}') }
	println(tags.IError{ n: 2 }.n)
}
