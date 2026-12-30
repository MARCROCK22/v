module main

import other

fn shift(limit int) int {
	return 1 << limit
}

fn cast(limit int) string {
	return '${u8(limit)} ${i8(limit)} ${rune(limit)}'
}

fn main() {
	limit := 3
	mut x := u8(1)
	x <<= limit
	println('${shift(2)} ${cast(65)} ${x} ${1 << limit}')
	for i in 0 .. limit {
		print(i)
	}
	println('')
	println(other.get())
}
