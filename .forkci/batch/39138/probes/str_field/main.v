fn wrap[T](x T) []T {
	return [x]
}

fn same[T](x T) T {
	return x
}

struct Box {
	s string
}

fn show[T](x T) {
	b := Box{
		s: wrap(x).str()
	}
	println(b.s)
}

fn main() {
	show(1)
	show('a')
}
