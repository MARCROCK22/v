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

fn run[T](x T, o ?Doc, other ?Doc) {
	mut p := o
	for i in 0 .. 3 {
		if p == none {
			break
		}
		show(p.size)
		p = maybe(1 - i)
	}
	println(x)
}

fn main() {
	run(1, ?Doc(Doc{4, 'a'}), ?Doc(Doc{5, 'b'}))
}
