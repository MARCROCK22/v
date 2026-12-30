fn show[T](x T) {
	println('${T.name}: ${x}')
}

fn kind[T](x T) string {
	_ = x
	return T.name
}

struct Holder[T] {
mut:
	o ?T
}

fn run(h Holder[int]) {
	if h.o != none {
		show(h.o)
	}
	if h.o == none {
		return
	}
	println(kind(h.o))
}

fn main() {
	run(Holder[int]{
			o: 3
		})
}
