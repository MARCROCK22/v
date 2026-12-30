fn both[T](x T) (T, []T) {
	return x, [x, x]
}

fn run[T](x T) {
	t := spawn both(x)
	a, b := t.wait()
	println(a)
	println(b)
	f := fn [T](x T) ([]T, T) {
		return [x], x
	}
	u := spawn f(x)
	c, d := u.wait()
	println(c)
	println(d)
}

fn main() {
	run(1)
	run('s')
}
