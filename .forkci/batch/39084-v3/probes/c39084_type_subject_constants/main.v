import shape

const own = 5
const minus = -3
const yes = true
const word = 'x'
const half = 1.50

fn main() {
	$match $int {
		own {
			println('own')
		}
		$else {
			println('else')
		}
	}
	$match $string {
		own {
			println('own')
		}
		word {
			println('word')
		}
		$else {
			println('else')
		}
	}
	$match $float {
		half {
			println('half')
		}
		own {
			println('own')
		}
		$else {
			println('else')
		}
	}
	println(shape.size)
}
