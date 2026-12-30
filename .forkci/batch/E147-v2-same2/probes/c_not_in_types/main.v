module main

struct Shape {
	size int
	name string
	big  f64
}

fn kind[T]() string {
	$if T !in [int, string] {
		return 'other'
	} $else $if T in [int] {
		return 'int'
	}
	return 'string'
}

fn main() {
	println(kind[int]() + ' ' + kind[string]() + ' ' + kind[f64]())
	$for field in Shape.fields {
		$if field.typ !in [int, string] {
			println('${field.name}: other type')
		}
		$if field.name !in ['size', 'name'] {
			println('${field.name}: other name')
		}
	}
}
