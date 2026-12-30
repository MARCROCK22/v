struct Receiver {
	n int = 7
}

struct Box[T] {
	name string
	item T
}

fn (r Receiver) all[T](list ...T) []T {
	return list
}

fn (r Receiver) boxed[T](list ...T) Box[T] {
	return Box[T]{'box', list[0]}
}

fn (r Receiver) by_name[T](list ...T) map[string]T {
	return {
		'first': list[0]
	}
}

fn (r Receiver) maybe[T](list ...T) !T {
	if list.len > 1 {
		return error('too many')
	}
	return list[0]
}

fn (r Receiver) both[T](list ...T) (T, int) {
	return list[0], list.len
}

fn main() {
	r := Receiver{}
	println(r.all('a', 'b')[1].to_upper())
	println(r.boxed(4, 5).item + 1)
	println(r.by_name('x')['first'].len)
	println(r.maybe(3) or { 0 })
	println(r.maybe('a', 'b') or { err.msg() })
	a, b := r.both('q', 'w', 'e')
	println('${a.len} ${b}')
}
