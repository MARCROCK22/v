fn id[T](x T) T {
	return x
}

fn run[T](x T, n int) {
	if true {
		v := [x]
		println(v)
	}
	for v in i64(n) .. n + 2 {
		y := id(v)
		println('${y} ${typeof(y).name}')
	}
	if true {
		k := x
		z := id(k)
		println(z)
	}
	for k in n .. n + 1 {
		z := id(k)
		println(z)
	}
	for i, v in [x] {
		y := id(v)
		z := id(i)
		println(y)
		println(z)
	}
}

fn main() {
	run(1.5, 3)
	run('s', 4)
}
