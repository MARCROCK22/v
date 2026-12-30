struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

type Names = Holder[string]

fn run[A](a A) {
	n := Names{'q'}
	k := n.names[A]
	println(k(a))
}

fn main() {
	run(1.5)
	run('s')
}
