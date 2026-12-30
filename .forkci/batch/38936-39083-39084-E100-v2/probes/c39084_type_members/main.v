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

fn kind[T](value T) string {
	number := 7
	mut seen := ''
	$match T {
		number { seen = 'number' }
		$else { seen = 'else' }
	}
	return '${seen} ${number} ${value}'
}

fn main() {
	number := 7
	$for field in Fields.fields {
		$match field.typ {
			number { println('number ${field.name}') }
			$else { println('else ${field.name}') }
		}
		$match field.unaliased_typ {
			number { println('unaliased number ${field.name}') }
			$else { println('unaliased else ${field.name}') }
		}
	}
	println(kind(1))
	println(kind('x'))
	println(number)
}
