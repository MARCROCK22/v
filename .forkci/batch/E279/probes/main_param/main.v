struct Box[T] {
	value T
}

interface Source {
	get() int
	set(b Box[int]) int
}

fn main() {
	list := []Source{}
	mut n := 0
	for s in list {
		n += s.get()
	}
	println(n)
}
