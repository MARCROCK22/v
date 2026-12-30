fn same[T](x T) T {
	return x
}

fn main() {
	n := {
		'a': 1
	}
	if x := same(n)['b'] {
		println(x)
	} else {
		println('none')
	}
}
