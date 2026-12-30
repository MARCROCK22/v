module main

import shape


fn main() {
	$match shape.size {
		4 { println('four') }
		5 { println('five') }
		$else { println('else') }
	}
	$match shape.size {
		1, 2 { println('1 or 2') }
		4, 5 { println('4 or 5') }
		$else { println('else') }
	}
	$match shape.size {
		7 { println('seven') }
		$else { println('not seven') }
	}
	$match shape.name {
		'y' { println('y') }
		'x' { println('x') }
		$else { println('else') }
	}
	$match shape.on {
		false { println('false') }
		true { println('true') }
	}
	$match shape.Num {
		string { println('string') }
		int { println('int') }
		$else { println('else') }
	}
	value := $match shape.size {
		5 { 'expr five' }
		$else { 'expr else' }
	}
	println(value)
}
