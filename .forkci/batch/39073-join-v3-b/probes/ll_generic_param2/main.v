fn run[T](v T, d T) string {
	f := fn [d] [T] (o ?T) T {
		if o == none {
			return d
		}
		return o
	}
	return '${f(v)} ${f(none)}'
}

fn main() {
	println(run(3, 7))
	println(run('x', 'b'))
}
