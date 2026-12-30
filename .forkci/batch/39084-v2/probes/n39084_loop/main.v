import shape

const own = 5
const minus = -3
const yes = true
const word = 'x'
const half = 1.50

const own_one = 1

struct Fields {
	plain  int
	nested &int = unsafe { nil }
}

fn main() {
	$for field in Fields.fields {
		$match field.indirections {
			shape.one { println('${field.name} imported') }
			$else { println('${field.name} else') }
		}
		$match field.indirections {
			0 { println('${field.name} 0') }
			own_one { println('${field.name} own') }
		}
	}
}
