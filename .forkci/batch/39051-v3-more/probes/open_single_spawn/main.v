fn twice[T](x T) []T {
	return [x, x]
}

fn keep[X](x X) X {
	return x
}

fn result[T](x T) []T {
	t := keep(spawn twice[T](x))
	return t.wait()
}

fn main() {
	println(result('a'))
	println(result(3))
}
