fn id[U](x U) U {
	return x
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
	w, v := true, 7
	f := fn [x] () string {
		mut items := Iter[T]{
			value: x
		}
		mut out := ''
		for v in items {
			y := id(v)
			out += '${y}'
		}
		return out
	}
	println(f())
	r1 := id(v)
	println(r1)
	r2 := id(w)
	println(r2)
}

fn main() {
	run('s')
}
