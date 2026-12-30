fn id[U](x U) U {
	return x
}

fn run[T](x T) {
	v := 7
	it := true
	a := 1.5
	index := 'q'
	println([[x]].map(|v| id(v)))
	println([[x]].map(id(it)))
	println([[x], [x, x]].sorted(id(a).len > id(b).len))
	println([]int{len: 2, init: id(index)})
	r1 := id(v)
	println(r1)
	r2 := id(it)
	println(r2)
	r3 := id(a)
	println(r3)
	r4 := id(index)
	println(r4)
}

fn main() {
	run('s')
}
