struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) echo[U](u U) U {
	return u
}

fn run[X](x X) {
	f := x.names[int, bool, f64]
	println(f(1))
}

fn main() {
	run(Holder[string]{'x'})
}
