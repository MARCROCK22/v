fn id[T](x T) T {
	return x
}

fn run[T](x T) {
	for i in 0 .. 2 {
		v := [i]
		same := id(v) == [i]
		println(same)
	}
	for _ in 0 .. 2 {
		v, n := x, i64(3)
		y := id(v)
		z := id(n)
		println(y)
		println(z)
	}
}

fn main() {
	run(1)
	run('s')
}
