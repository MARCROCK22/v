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

struct Holder {
	text string = (one + one).text()
}

fn main() {
	println(Holder{}.text)
}
