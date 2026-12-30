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

fn main() {
	deep := Deep{}
	$for field in deep.inner.fields {
		println(field.name)
	}
	$for field in deep.inner.deep.fields {
		println(field.name)
	}
	outer := Outer{}
	$for field in outer.Circle.fields {
		println(field.name)
	}
	$for field in outer.Circle.inner.fields {
		println(field.name)
	}
	$for field in outer.StopWatch.fields {
		println(field.name)
	}
	$for field in outer.at.fields {
		println(field.name)
	}
}
