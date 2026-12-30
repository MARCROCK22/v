import arrays

fn show[T](xs []T) {
	println(arrays.chunk(xs, 2).str())
	println(arrays.concat(xs, xs[0]).str())
	println(arrays.uniq(xs).map(it.str()).join('-'))
}

fn main() {
	show([1, 2, 3])
	show(['a', 'b'])
}
