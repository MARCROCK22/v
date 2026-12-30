module main

type Num = int

const size = 5
const on = true
const off = false
const name = 'x'


fn main() {
	$if off {
		unsafe {
			asm arm64 {
				mov x0, x0
			}
		}
	} $else {
		println('none')
	}
}
