fn run[T](x T) {
	f := fn [T](x T) []T {
		return [x, x]
	}
	t := spawn f(x)
	println(x in t.wait())
	u := spawn f(x)
	println(u.wait() == [x, x])
}

fn main() {
	run(1)
	run('s')
}
