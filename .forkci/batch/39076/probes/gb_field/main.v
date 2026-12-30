fn show[T](x T) {
	println('${T.name}: ${x}')
}

fn kind[T](x T) string {
	return T.name
}

fn id[T](x T) T {
	return x
}

fn same[T](a T, b T) string {
	return T.name
}

fn opt[T](x ?T) string {
	return T.name
}

fn first[T](a []T) string {
	return T.name
}

fn count[T](all ...T) string {
	return '${T.name} ${all.len}'
}

struct Holder[T] {
	mut:
	o ?T
}

fn run[T](h Holder[T]) {
	if h.o != none {
		show(h.o)
	}
	if h.o == none {
		return
	}
	println(kind(h.o))
}

fn plain(h Holder[int]) {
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
	plain(Holder[int]{
			o: 3
		})
}
