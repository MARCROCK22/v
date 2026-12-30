fn kind[T](x T) string {
	return T.name
}

fn show[T](x T) string {
	return '${T.name}: ${x}'
}

fn same[T](a T, b T) string {
	return T.name
}

fn count[T](x T, list []T) string {
	return '${T.name} ${list.len}'
}

fn turned[T](list []T, x T) string {
	return '${T.name} ${list.len}'
}

struct Holder {
mut:
	o   ?int
	all []?int
}

fn main() {
	list := [Holder{
		o: 3
	}, Holder{}, Holder{
		o: 4
	}]
	for h in list {
		println(kind(h.o))
		if h.o == none {
			println('none')
			continue
		}
		println(show(h.o))
	}
}
