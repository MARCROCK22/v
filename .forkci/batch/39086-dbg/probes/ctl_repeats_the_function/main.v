fn run[T](x T) {
	f := fn [T](y T) []T {
		return [y, y]
	}
	r := f(x)
	println(r)
}

fn main() {
	run(1)
	run('s')
}
