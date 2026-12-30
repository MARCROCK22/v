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
struct Item {
	text string = same('item')
	size int = 3
}
fn main() {
	a := Amount{1}
	b := Amount{2}
	println(same(1))
	println((a + b).text())
	items := map[string]Item{}
	println(items['a'].text)
}
