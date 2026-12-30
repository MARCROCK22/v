struct Box[T] {
	value T
}

interface Source {
	get() Box[int]
}

fn test_no_source() {
	list := []Source{}
	mut n := 0
	for s in list {
		n += s.get().value
	}
	assert n == 0
}
