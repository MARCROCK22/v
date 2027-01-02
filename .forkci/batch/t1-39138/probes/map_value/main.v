fn wrap[T](x T) []T {
	return [x]
}

fn same[T](x T) T {
	return x
}

fn show[V](x map[string]V) {
	println(same(x).str())
	println(wrap(x).str())
	println(same(x).keys().str())
}

fn main() {
	show({
		'a': 1
	})
}
