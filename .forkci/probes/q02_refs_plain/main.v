struct Command {
	n int
}

fn (a Command) == (b Command) bool {
	return a.n % 10 == b.n % 10
}

fn same[T](a T, b T) bool {
	return a == b
}

fn main() {
	x, y, z := &Command{2}, &Command{12}, &Command{3}
	println('plain ${x == y} ${x == z} ${x == x}')
	println('generic ${same(x, y)} ${same(x, z)} ${same(x, x)}')
	println('in ${x in [y]} ${x in [z]} ${x in [x]}')
}
