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

fn run[T](o ?T, other ?T) {
	mut p := o
	if p == none {
		return
	}
	p = other
	show(p.size)
}

fn main() {
	run(?Doc(Doc{4, 'a'}), ?Doc(Doc{5, 'b'}))
}
