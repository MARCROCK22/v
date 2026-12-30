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

fn biggest[T](a T, b T) T {
	return if a > b { a } else { b }
}

fn run[T](o ?[]T) {
	if o != none {
		println(biggest(o[0], 5))
		println(biggest(5, o[1]))
	}
}

fn main() {
	run(?[]int([1, 2]))
}
