import shapes

type Id = int

fn name[T](_ T) string {
	return T.name
}

fn both[A, B](a A, b B) string {
	return name(a) + ' ' + name(b)
}

fn main() {
	println(both(Id(1), shapes.Id('x')))
	println(both(shapes.Id('x'), Id(1)))
}
