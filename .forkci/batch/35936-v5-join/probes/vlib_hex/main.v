module main

import lib.codec.hex
import encoding.hex as vhex

fn same[T](value T) T {
	return value
}

fn main() {
	println('${same(hex.next())} ${hex.encode([u8(1)])} ${vhex.encode([u8(1)])}')
}
