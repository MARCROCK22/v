import time

struct Inner {
	n int
}

struct Circle {
	radius int
	inner  Inner
}

struct Square {
	side  int
	inner Inner
}

type Shape = Circle | Square

interface Figure {
	inner Inner
}

struct Deep {
	inner struct {
		low  int
		deep struct {
			high int
		}
	}
}

struct Outer {
	time.StopWatch
	Circle
	at C.tm
}

fn (c Circle) show() {
	$for field in c.inner.fields {
		println(field.name)
	}
}

fn find(n int) ?Circle {
	return if n > 0 { Circle{} } else { none }
}

fn load(n int) !Circle {
	return if n > 0 { Circle{} } else { error('none') }
}

fn main() {
	shape := Shape(Circle{})
	if shape is Circle {
		$for field in shape.fields {
			println(field.name)
		}
		$for field in shape.inner.fields {
			println(field.name)
		}
	}
	match shape {
		Square {
			$for field in shape.inner.fields {
				println(field.name)
			}
		}
		else {}
	}
	figure := Figure(Circle{})
	$for field in figure.inner.fields {
		println(field.name)
	}
	if figure is Circle {
		$for field in figure.inner.fields {
			println(field.name)
		}
	}
	if circle := find(1) {
		$for field in circle.inner.fields {
			println(field.name)
		}
	}
	if loaded := load(1) {
		$for field in loaded.inner.fields {
			println(field.name)
		}
	} else {
		$for field in err.fields {
			println(field.name)
		}
	}
	maybe := find(1)
	$for field in maybe.inner.fields {
		println(field.name)
	}
	if maybe != none {
		$for field in maybe.inner.fields {
			println(field.name)
		}
	}
	each := fn (item Circle) {
		$for field in item.inner.fields {
			println(field.name)
		}
	}
	each(Circle{})
	for item in [Circle{}] {
		$for field in item.inner.fields {
			println(field.name)
		}
	}
	first, second := Circle{}, Square{}
	$for field in second.inner.fields {
		println(field.name)
	}
	shared common := Circle{}
	rlock common {
		$for field in common.inner.fields {
			println(field.name)
		}
	}
	first.show()
}
