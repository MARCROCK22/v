struct Box[T] {
	value T
	n     int
}

struct Pair[A, B] {
	a A
	b B
}

type MapBox = Box[map[string]int]

fn main() {
	$for f in MapBox.fields {
		println(f.name)
	}
	println('end')
}
