fn id[T](x T) T {
	return x
}

fn run[T](x T) {
	f := fn [x] [T]() T {
		if true {
			v := [x]
			same := id(v) == [x]
			println(same)
		}
		v, w := x, 1
		z := id(w)
		println(z)
		return id(v)
	}
	r := f()
	println(r)
}

fn main() {
	run(1)
	run('s')
}
