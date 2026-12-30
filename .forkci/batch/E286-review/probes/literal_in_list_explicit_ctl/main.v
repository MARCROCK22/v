struct Table[T] {
mut:
	by map[string]T
	n  int
}

fn main() {
	numbers := {
		'a': 3
	}
	l := [Table[int]{
		by: numbers
	}]
	println(l[0].by['a'])
}
