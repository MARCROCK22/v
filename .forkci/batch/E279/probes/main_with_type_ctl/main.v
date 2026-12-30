struct Box[T] {
	value T
}

interface Source {
	get() Box[int]
}

struct S {}

fn (s S) get() Box[int] {
	return Box[int]{3}
}

fn main() {
	list := [Source(S{})]
	mut n := 0
	for s in list {
		n += s.get().value
	}
	println(n)
}
