import shape

const own = 5
const minus = -3
const yes = true
const word = 'x'
const half = 1.50

const depends = $if shape.on { 5 } $else { 6 }

fn main() {
	$match own {
		depends { println('depends') }
		$else { println('wrong else') }
	}
	$match shape.size {
		depends { println('depends again') }
		$else { println('wrong else') }
	}
}
