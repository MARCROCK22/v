type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn list_of[T](x T) []T {
	return [x, x]
}

fn pick_match[T](ok bool, x T) string {
	m := match ok {
		true { list_of(x) }
		false { []T{} }
	}
	return '${m} | ${match ok {
		true { list_of(x) }
		false { []T{} }
	}}'
}

fn pick_if_else[T](empty bool, x T) string {
	v := if empty { []T{} } else { list_of(x) }
	return '${v} | ${if empty { []T{} } else { list_of(x) }}'
}

fn main() {
	println(pick_match(true, 7))
	println(pick_match(true, Id(7)))
	println(pick_if_else(false, 7))
	println(pick_if_else(false, Id(7)))
}
