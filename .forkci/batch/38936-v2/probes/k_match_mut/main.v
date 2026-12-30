module main

import shape


fn main() {
	$match mut shape.size {
		5 { println(5) }
		$else { println(6) }
	}
}
