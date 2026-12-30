module main

import shape

const a = $if shape.on { 2 } $else { 3 }
const b = $if a == 2 { 'two' } $else { 'three' }
const c = 'x' + $if b == 'two' { 'y' } $else { 'z' }
const d = [1, $if shape.size == 5 { 6 } $else { 7 }]
const e = {
	'k': $if shape.off { 1 } $else { 2 }
}

struct E {
	n int = $if a == 2 { 8 } $else { 9 }
}

fn main() {
	println('${a} ${b} ${c} ${d} ${e.len} ${E{}.n}')
	$if c == 'xy' {
		println('c')
	} $else {
		println('wrong')
	}
	$if shape.maybe == 2 {
		println('maybe')
	} $else {
		println('wrong')
	}
	numbers := [a]int{}
	println(numbers.len)
}
