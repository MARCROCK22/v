fn id[U](x U) U {
	return x
}

fn name_of[U](_ U) string {
	return U.name
}

fn bigger[U](a U, b U) U {
	return if a > b { a } else { b }
}

fn run[T](x T) {
	if true {
		index, w0 := 7, true
		println(index)
		println(w0)
	}
	ys := []int{len: 2, init: id(index)}
	println(ys)
	println(x)
}

fn main() {
	run('s')
}
