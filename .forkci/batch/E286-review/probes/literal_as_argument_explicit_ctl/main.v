struct Table[T] {
mut:
	by map[string]T
	n  int
}

fn read(t Table[int]) int {
	return t.by['a']
}

fn main() {
	numbers := {
		'a': 3
	}
	println(read(Table[int]{ by: numbers }))
}
