import shape

const own = 5
const minus = -3
const yes = true
const word = 'x'
const half = 1.50

struct Fields {
	plain  int
	nested int
}

fn main() {
	$for field in Fields.fields {
		$match field.name {
			shape.field { println('${field.name} imported') }
			$else { println('${field.name} else') }
		}
	}
}
