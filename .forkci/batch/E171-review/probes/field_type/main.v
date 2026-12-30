const size = 2

struct Box[T] {
	value T
}

struct Row {
	many [size]Box[int]
	one  Box[int]
}

fn main() {
	$for f in Row.fields {
		$if f.typ is Box[int] {
			println('${f.name} is a box')
		} $else {
			println('${f.name} is another type')
		}
	}
}
