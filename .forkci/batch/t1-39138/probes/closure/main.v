fn wrap[T](x T) []T {
	return [x]
}

fn same[T](x T) T {
	return x
}

fn show[T](x T) {
	f := fn [x] [T] () string {
		return wrap(x).str()
	}
	println(f())
}

fn main() {
	show(1)
	show('a')
}
