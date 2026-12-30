module main

type Num = int

const size = 5
const on = true
const off = false
const name = 'x'


fn main() {
	$if off {
		data := $embed_file('missing.bin')
		println(data.len)
	} $else {
		println('none')
	}
}
