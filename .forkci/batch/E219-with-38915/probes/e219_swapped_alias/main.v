struct Pair[A, B] {}

fn (p Pair[A, B]) names() string {
	return '${A.name},${B.name}'
}

type Swapped[A, B] = Pair[B, A]

struct Outer {
	Swapped[int, string]
}

fn main() {
	println(Outer{}.names())
}
