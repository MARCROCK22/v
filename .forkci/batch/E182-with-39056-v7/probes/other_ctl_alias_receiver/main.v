struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

type Names = Holder[string]

fn main() {
	n := Names{'q'}
	k := n.names[int]
	println(k(2))
}
