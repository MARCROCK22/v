module main

type Num = int

const size = 5
const on = true
const off = false
const name = 'x'

const n = $if off { 1 } $else { 2 }

fn main() {
	$if n == 2 {
		println('two')
	} $else {
		println('other')
	}
}
