fn id[U](x U) U {
	return x
}

struct Bag {
	n int
}

fn (b Bag) map(text string) string {
	return '${b.n} ${text}'
}

fn (b Bag) sorted(x f64) string {
	return '${b.n} ${x}'
}

fn run[T](x T) {
	it, a := 'q', 1.5
	bag := Bag{4}
	println(bag.map(id(it)))
	println(bag.sorted(id(a)))
	println(x)
}

fn main() {
	run('s')
}
