module main

import shape

const a = $if shape.Num is int && shape.five == 5 { 1 } $else { 0 }

fn main() {
	println(a)
	$if shape.Num is int && shape.five == 5 {
		println('then')
	} $else {
		println('else')
	}
}
