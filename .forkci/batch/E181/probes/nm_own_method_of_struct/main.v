struct Bag {}

fn (b Bag) map(text string) string {
	return text
}

fn (b Bag) sorted(n string) string {
	return n
}

fn kind[U](x U) string {
	return '${U.name} ${x}'
}

fn run[T](x T) {
	it := 1.5
	a := u8(3)
	bag := Bag{}
	println(bag.map(kind(it)))
	println(bag.sorted(kind(a)))
	println(x)
}

fn main() {
	run('s')
}
