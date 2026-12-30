struct Box[T] {
	value T
}

interface Source {
	get() Box[int]
}

fn main() {
	list := []Source{}
	mut n := 0
	for s in list {
		n += s.get().value
	}
	println(n)
}
