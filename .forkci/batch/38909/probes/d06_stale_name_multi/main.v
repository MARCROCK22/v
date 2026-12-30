fn id[T](x T) T {
	return x
}

fn run[T](x T) {
	if true {
		v := fn [T](n T) T {
			return n
		}
		println(v(x))
	}
	v, w := x, 1
	println(id(v))
	println(id(w))
}

fn main() {
	run(1)
	run('s')
}
