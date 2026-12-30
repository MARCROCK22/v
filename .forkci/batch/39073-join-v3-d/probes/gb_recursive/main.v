fn show[T](x T) {
	println('${T.name}: ${x}')
}

fn walk[T](o ?T, n int) {
	if o == none || n == 0 {
		return
	}
	show(o)
	walk(o, n - 1)
	walk[T](o, 0)
}

fn main() {
	walk(?int(3), 2)
}
