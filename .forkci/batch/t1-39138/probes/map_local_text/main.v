fn same[T](x T) T {
	return x
}

fn show[T](x T) {
	y := x
	texts := [1, 2].map(same(y)).join('-')
	println(texts)
	for z in [x, y] {
		println([1, 2].map(same(z)).join('+'))
	}
}

fn main() {
	show('a')
}
