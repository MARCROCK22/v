fn name[U](_ U) string {
	return U.name
}

fn same[U](x U) U {
	return x
}

struct Holder[T] {
	value T
}

fn (h Holder[T]) dict() map[string]T {
	return {
		'a': h.value
	}
}

fn run[T](h Holder[T]) string {
	return h.dict().values().map(name(it))[0]
}

fn main() {
	println(run(Holder[int]{1}))
}
