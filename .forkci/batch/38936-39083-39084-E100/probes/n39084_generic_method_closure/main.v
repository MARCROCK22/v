import shape

const own = 5
const minus = -3
const yes = true
const word = 'x'
const half = 1.50

struct Thing {}

fn (t Thing) method() string {
	$match own {
		shape.size { return 'method' }
		$else { return 'wrong method' }
	}
	return ''
}

fn check[T](value T) string {
	$match own {
		shape.limit {
			return 'wrong limit'
		}
		shape.size {
			$if T is int {
				return 'int'
			}
			return 'other'
		}
	}
	return 'wrong end'
}

fn main() {
	println(check(1))
	println(check('x'))
	println(Thing{}.method())
	base := 2
	add := fn [base] () int {
		$match own {
			shape.size { return base + 1 }
			$else { return base }
		}
		return 0
	}
	println(add())
}
