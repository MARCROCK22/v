import shape

const own = 5
const minus = -3
const yes = true
const word = 'x'
const half = 1.50

const box = 'Box'

struct Box {}

struct Fields {
	plain  int
	nested &int = unsafe { nil }
}

fn kind[T]() string {
	$match T.name {
		box { return 'box' }
		$else { return 'else' }
	}
	return ''
}

fn main() {
	println(kind[Box]())
	println(kind[Fields]())
	$for field in Fields.fields {
		limit := 1
		$match field.indirections {
			limit { println('${field.name} local') }
			$else { println('${field.name} else') }
		}
	}
}
