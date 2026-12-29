fn same[T](x T) T {
	return x
}

fn need(s string) string {
	return s
}

fn show[T](x T) {
	println([same(x)])
	println([same(x), x][0])
	println([same(x)].len)
	println({
		'a': same(x)
	})
	println(need([same(x)].str()))
}

fn main() {
	show('s')
	show(1.5)
}
