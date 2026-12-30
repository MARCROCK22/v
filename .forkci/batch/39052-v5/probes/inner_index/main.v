fn id[U](x U) U {
	return x
}

fn run[T](x T) {
	n, index := 'q', true
	ys := []int{len: 3, init: id(index)}
	println(ys)
	r1 := id(index)
	println(r1)
	r2 := id(n)
	println(r2)
	println(x)
}

fn main() {
	run('s')
}
