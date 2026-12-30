fn twice[T](x T) []T {
	return [x, x]
}

fn all[T](xs []T) [][]T {
	mut threads := []thread []T{}
	for x in xs {
		threads << spawn twice[T](x)
	}
	return threads.wait()
}

fn main() {
	println(all(['a', 'b']))
	println(all([1, 2]))
}
