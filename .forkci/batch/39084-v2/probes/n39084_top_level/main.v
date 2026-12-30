import shape

const own = 5
const minus = -3
const yes = true
const word = 'x'
const half = 1.50

$match own {
	shape.limit {
		const chosen = 'limit'

		fn picked() string {
			return 'limit'
		}
	}
	shape.size {
		const chosen = 'size'

		fn picked() string {
			return 'size'
		}
	}
	$else {
		const chosen = 'else'

		fn picked() string {
			return 'else'
		}
	}
}

fn main() {
	println(chosen)
	println(picked())
	$if chosen == 'size' {
		println('then')
	} $else {
		println('else')
	}
}
