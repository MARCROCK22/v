fn same[T](value T) T {
	return value
}
struct Amount {
	n int
}

fn (a Amount) + (b Amount) Amount {
	return Amount{same(a.n + b.n)}
}

fn (a Amount) text() string {
	return 'amount ${a.n}'
}
const one = Amount{1}
const two = Amount{2}
const both = (one + two).text()

fn main() {
	println(both)
}
