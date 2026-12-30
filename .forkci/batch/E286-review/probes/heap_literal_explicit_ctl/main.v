struct Table[T] {
mut:
	by map[string]T
	n  int
}

fn main() {
	numbers := {
		'a': 3
	}
	t := &Table[int]{
		by: numbers
	}
	println(t.by['a'])
}
