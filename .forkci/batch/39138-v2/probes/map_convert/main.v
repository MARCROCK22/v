fn wrap[T](x T) []T {
	return [x]
}

fn same[T](x T) T {
	return x
}

fn convert[T, U](items []T, f fn (T) U) []U {
	mut out := []U{}
	for i in items {
		out << f(i)
	}
	return out
}

fn show[T](x T) {
	println(convert(wrap(x), fn [T](y T) string {
		return y.str()
	}))
}

fn main() {
	show(1)
}
