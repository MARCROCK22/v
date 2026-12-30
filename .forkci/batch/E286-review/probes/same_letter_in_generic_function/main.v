struct Table[T] {
mut:
	by map[string]T
	n  int
}

fn table[T](m map[string]T) Table[T] {
	return Table{
		by: m
	}
}

fn (t Table[T]) with(m map[string]T) Table[T] {
	return Table{
		by: m
	}
}

fn numbers_beside[T](x T) string {
	numbers := {
		'a': 3
	}
	t := Table{
		by: numbers
	}
	return '${x} ${t.by['a']}'
}

fn main() {
	t := table({
		'a': 'x'
	})
	println(t.by['a'])
	println(t.with({
		'a': 'y'
	}).by['a'])
	println(numbers_beside('z'))
}
