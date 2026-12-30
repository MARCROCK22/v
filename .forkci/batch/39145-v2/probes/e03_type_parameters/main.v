struct Point {
	x int
	y int
}

struct Line {
	start Point
	width int
}

enum Color {
	red
	green
}

type Shape = Line | Point

const x = 7

fn (p Point) sum(more int) int {
	return p.x + p.y + more
}

fn fields[T]() {
	$for item in T.fields {
		println('field ${item.name}')
	}
}

fn values[E](value E) {
	$for item in E.values {
		println('value ${item.name}')
	}
	println(value)
}

fn variants[S](value S) {
	$for item in S.variants {
		println('variant ${typeof(item.typ).name}')
	}
	$for item in value.variants {
		println('own ${typeof(item.typ).name}')
	}
}

fn methods[T](value T) {
	$for item in T.methods {
		println('method ${item.name}')
		$for param in item.params {
			println('param ${param.name}')
		}
	}
}

fn both[K, V](key K, value V) {
	$for item in K.fields {
		println('key ${item.name}')
	}
	$for item in V.fields {
		println('value ${item.name}')
	}
	$for item in value.fields {
		$if item.typ is Point {
			$for inner in Point.fields {
				println('inner ${inner.name}')
			}
			part := value.$(item.name)
			$for inner in part.fields {
				println('part ${inner.name}')
			}
		}
	}
	println(key)
}

fn main() {
	fields[Point]()
	values(Color.red)
	variants(Shape(Point{}))
	methods(Point{})
	both(Point{}, Line{})
	println(x)
}
