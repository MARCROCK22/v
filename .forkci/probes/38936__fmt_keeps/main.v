module main

import shape

fn main() {
	$if shape.size == 5 && shape.Num is int {
		println('a')
	} $else $if !shape.on {
		println('b')
	}
	$match shape.size {
		5 {
			println('c')
		}
		$else {
			println('d')
		}
	}
}
