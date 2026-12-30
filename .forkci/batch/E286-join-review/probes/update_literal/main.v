struct Table[T] {
mut:
	by map[string]T
	n  int
}

fn main() {
	numbers := {
		'a': 3
	}
	old := Table[int]{
		n: 5
	}
	t := Table{
		...old
		by: numbers
	}
	println('${t.by['a']} ${t.n}')
}
