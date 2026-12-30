struct Doc {
	size int
	name string
}

struct Box {
mut:
	o ?Doc
}

fn show[T](x T) {
	println('${T.name}: ${x}')
}

fn maybe(n int) ?Doc {
	if n < 0 {
		return none
	}
	return Doc{n, 'a'}
}

fn change[T](mut o ?T) {
	o = none
}

fn run[T](o ?[]T, other ?[]T) {
	f := fn [o, other] [T]() {
		mut p := o
		if p != none {
			p = other
			show(p.len)
		}
	}
	f()
}

fn main() {
	run(?[]int([1]), ?[]int([2, 3]))
}
