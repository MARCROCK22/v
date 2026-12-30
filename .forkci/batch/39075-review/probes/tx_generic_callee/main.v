fn show[T](x T) string {
	return '${T.name} ${x}'
}

fn text(mut a ?[]int) string {
	if a != none {
		return show(a)
	}
	return 'none'
}

fn main() {
	mut p := ?[]int([1, 2])
	println(text(mut p))

	p = none
	println(text(mut p))
}
