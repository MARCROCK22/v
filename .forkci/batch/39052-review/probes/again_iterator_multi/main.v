fn id[U](x U) U {
	return x
}

fn name_of[U](_ U) string {
	return U.name
}

fn bigger[U](a U, b U) U {
	return if a > b { a } else { b }
}

struct Iter[T] {
	value T
mut:
	done bool
}

fn (mut i Iter[T]) next() ?T {
	if i.done {
		return none
	}
	i.done = true
	return i.value
}

fn run[T](x T) {
	if true {
		v, w0 := 7, true
		println(v)
		println(w0)
	}
	mut it0 := Iter[T]{
		value: x
	}
	for v in it0 {
		y := id(v)
		println(y)
	}
}

fn main() {
	run('s')
}
