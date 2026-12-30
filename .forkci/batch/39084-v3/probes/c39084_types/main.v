import shape

const own = 5
const minus = -3
const yes = true
const word = 'x'
const half = 1.50

struct Fields {
	number int
	text   string
	flag   bool
}

fn kind[T]() string {
	$match T {
		string { return 'string' }
		shape.Num { return 'number' }
		$else { return 'else' }
	}
	return ''
}

fn main() {
	println(kind[int]())
	println(kind[string]())
	println(kind[shape.Num]())
	$for field in Fields.fields {
		$match field.typ {
			int { println('int ${field.name}') }
			string { println('string ${field.name}') }
			$else { println('else ${field.name}') }
		}
	}
}
