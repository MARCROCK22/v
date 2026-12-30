struct Box[T] {
	value T
}

interface Source {
	get() Box[int]
}

fn read(s Source) int {
	return s.get().value
}

fn main() {
	list := []Source{}
	mut n := 0
	for s in list {
		n += read(s)
	}
	println(n)
}
