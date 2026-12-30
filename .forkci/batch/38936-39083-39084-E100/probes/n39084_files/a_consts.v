module main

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

$match own {
	shape.limit {
		const third = 1
	}
	own {
		const third = 2
	}
	$else {
		const third = 3
	}
}
