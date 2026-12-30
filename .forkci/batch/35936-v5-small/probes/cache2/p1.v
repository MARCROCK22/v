module main

import user

fn main() {
	mut v := user.value()
	v.id++
	print('[${user.report()} ${v.id}] ')
}
