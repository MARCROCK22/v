module main

import shape

fn f[T]() string {
	$if sizeof(T) + 1 == 9 {
		return 'eight'
	}
	return 'wrong'
}

fn main() {
	$if sizeof(int) * 2 == 8 {
		println('product')
	} $else {
		println('wrong')
	}
	$if sizeof(u8) - 1 == 0 {
		println('difference')
	} $else {
		println('wrong')
	}
	println(f[u64]())
	println(shape.size)
}
