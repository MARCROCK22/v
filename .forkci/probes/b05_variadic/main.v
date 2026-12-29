fn run[T](x T) {
	f := fn [T](xs ...T) []T {
		return xs
	}
	println(f(x, x))
	println(f(...[x, x, x]))
}

fn main() {
	run(1)
	run('s')
}
