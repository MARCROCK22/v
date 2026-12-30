struct Box[T] {
	value T
	n     int
}

struct Pair[A, B] {
	a A
	b B
}

fn main() {
	$for f in Box[[]map[string]int].fields {
		println(f.name)
	}
	println('end')
}
