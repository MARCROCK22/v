fn pair[T](n int, x T) string {
	return '${n}${x}'
}

fn show[T](x T) {
	println([1, 2].map(pair(it, x)).join('-'))
	println([1, 2].map(pair(it, x)).filter(it.len > 1).join('-'))
}

fn main() {
	show('a')
	show(7)
}
