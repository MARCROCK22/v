import shapes

struct Base {
	offset int
}

fn (h Base) tagged[T](x T) string {
	return 'host ${h.offset} ${x} ${T.name}'
}

fn (h Base) first[T](xs []T) T {
	return xs[0]
}

struct Person {
	Base
}

fn main() {
	println(shapes.run(Person{ Base: Base{8} }, 5))
}
