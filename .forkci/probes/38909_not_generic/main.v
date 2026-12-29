fn run[T](x T) []T {
	pair := fn (n int) []int {
		return [n, n]
	}
	got := pair(5)
	println(got)
	println(got[0])
	return [x]
}

fn main() {
	run('s')
}
