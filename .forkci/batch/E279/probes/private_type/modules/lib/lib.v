module lib

struct Box[T] {
	value T
}

pub fn used() int {
	return 1
}

interface Source {
	get() Box[int]
}

fn read(s Source) int {
	return s.get().value
}

pub fn unused() int {
	list := []Source{}
	mut n := 0
	for s in list {
		n += read(s)
	}
	return n
}
