struct Box[T] {
	value T
}

interface Source {
	get() ?Box[int]
}

fn find() ?Source {
	return none
}

fn main() {
	if s := find() {
		if b := s.get() {
			println(b.value)
		}
	} else {
		println('none')
	}
}
