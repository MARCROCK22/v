struct Pair[A, B] {}

fn (p Pair[A, B]) names() string {
	return '${A.name},${B.name}'
}

type WithInt[T] = Pair[int, T]

struct Outer {
	WithInt[string]
}

fn main() {
	println(Outer{}.names())
}
