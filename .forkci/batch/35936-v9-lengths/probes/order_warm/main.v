module main

import user
import deep

fn same[T](value T) T {
	return value
}

fn main() {
	print('[${same(user.value())} ${same(deep.next())}] ')
}
