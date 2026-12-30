fn show[T](x T) {
	println('${T.name}: ${x}')
}

fn same[T](a T, b T) string {
	return T.name
}

fn count[T](x T, list []T) string {
	return '${T.name} ${list.len}'
}

fn id[T](x T) T {
	return x
}

fn run[T](o ?[]T) {
	list := o or { return }
	show(list[0])
	if v := o {
		show(v[0])
	}
}

fn main() {
	run(?[]int([1, 2]))
}
