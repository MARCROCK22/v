struct Box[T] {
	name string
	item T
}

fn all[T](list ...T) []T {
	return list
}

fn boxed[T](list ...T) Box[T] {
	return Box[T]{'box', list[0]}
}

fn by_name[T](list ...T) map[string]T {
	return {
		'first': list[0]
	}
}

fn maybe[T](list ...T) !T {
	if list.len > 1 {
		return error('too many')
	}
	return list[0]
}

fn both[T](list ...T) (T, int) {
	return list[0], list.len
}

fn main() {
	println(all('a', 'b')[1].to_upper())
	println(boxed(4, 5).item + 1)
	println(by_name('x')['first'].len)
	println(maybe(3) or { 0 })
	println(maybe('a', 'b') or { err.msg() })
	a, b := both('q', 'w', 'e')
	println('${a.len} ${b}')
}
