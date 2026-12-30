struct Box[T] {
	value T
	n     int
}

struct Pair[A, B] {
	a A
	b B
}

fn show[T](x T) {
	$for f in Box[map[string]T].fields {
		println(f.name)
	}
	println(x)
}

fn main() {
	show(5)
}
