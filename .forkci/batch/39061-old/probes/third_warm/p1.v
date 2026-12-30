module main

import user

fn main() {
	mut v := user.value()
	v.n++
	print('[${user.report()} ${v.n}] ')
}
