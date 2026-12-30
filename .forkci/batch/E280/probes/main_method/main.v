struct Box[T] {
	value T
}

struct S {}

fn (s S) sum(b ...Box[int]) int {
	mut n := 0
	for x in b {
		n += x.value
	}
	return n
}

fn main() {
	println(S{}.sum())
}
