module main

import shape

fn helper() int {
	return 1
}

fn main() {
	x := 1
	$match shape.size {
		6 { println(x) }
		7, 8 { println(helper()) }
		$else { println('else') }
	}
}
