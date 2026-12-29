fn run[T](x T) {
	f := (fn [T](x T) []T {
		return [x]
	})
	println(f[T](x))
	g := unsafe {
		fn [T](x T) []T {
			return [x, x]
		}
	}
	println(g[T](x))
}

fn main() {
	run(1)
	run('s')
}
