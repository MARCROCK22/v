fn next(n int) int {
	return n + 1
}

fn num(o ?int) int {
	return o or { -1 }
}

fn run[T](v T, s string) {
	f := fn (o ?int) int {
		if o == none {
			return -5
		}
		return o + 1
	}
	println('${f(3)} ${s}')
}

fn main() {
	run(3, 'a')
	run('x', 'b')
}
