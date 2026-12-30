fn run[T](f fn (T) []T, x T) {
	t := spawn f(x)
	println(t.wait())
}

fn main() {
	run(fn (x int) []int {
		return [x]
	}, 1)
	run(fn (x string) []string {
		return [x]
	}, 's')
}
