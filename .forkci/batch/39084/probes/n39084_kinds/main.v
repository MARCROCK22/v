import shape

const own = 5
const minus = -3
const yes = true
const word = 'x'
const half = 1.50

fn main() {
	$match own {
		shape.size { println('own') }
		$else { println('wrong else') }
	}
	$match own {
		shape.mask { println('own') }
		$else { println('wrong else') }
	}
	$match 5 {
		shape.size { println('5') }
		$else { println('wrong else') }
	}
	$match 0x5 {
		shape.size { println('0x5') }
		$else { println('wrong else') }
	}
	$match minus {
		shape.low { println('minus') }
		$else { println('wrong else') }
	}
	$match yes {
		shape.on { println('yes') }
		$else { println('wrong else') }
	}
	$match word {
		shape.name { println('word') }
		$else { println('wrong else') }
	}
	$match 'x' {
		shape.name { println('"x"') }
		$else { println('wrong else') }
	}
	$match half {
		shape.ratio { println('half') }
		$else { println('wrong else') }
	}
	$match `a` {
		shape.letter { println('`a`') }
		$else { println('wrong else') }
	}
}
