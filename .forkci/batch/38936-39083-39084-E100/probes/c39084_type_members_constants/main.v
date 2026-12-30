import shape

const own = 5
const minus = -3
const yes = true
const word = 'x'
const half = 1.50

struct Fields {
	plain int
	text  string
}

fn kind[T]() string {
	$match T {
		own { return 'own' }
		$else { return 'else' }
	}
	return ''
}

fn main() {
	$for field in Fields.fields {
		$match field.typ {
			own { println('own ${field.name}') }
			$else { println('else ${field.name}') }
		}
		$match field.typ {
			shape.name { println('imported ${field.name}') }
			$else { println('else ${field.name}') }
		}
	}
	println(kind[int]())
	println(kind[string]())
}
