import shape

const own = 5
const minus = -3
const yes = true
const word = 'x'
const half = 1.50

fn main() {
	$match own {
		4 { println('wrong 4') }
		5 { println('5') }
		$else { println('wrong else') }
	}
	$match own {
		own { println('own') }
		$else { println('wrong else') }
	}
	$match word {
		'y' { println('wrong y') }
		'x' { println('x') }
	}
	$match own {
		6, 7 { println('wrong 6') }
		$else { println('else') }
	}
	println(shape.size)
}
