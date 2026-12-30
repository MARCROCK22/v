struct Point {
	x int
}

fn (p Point) str() string {
	return 'P${p.x}'
}

struct Holder[T] {
	items []T
}

fn wrap[T](x T) []T {
	return [x, x]
}

fn give[T](x T) ![]T {
	return [x, x]
}

fn hold[T](x T) Holder[T] {
	return Holder[T]{
		items: [x, x]
	}
}

fn table[T](x T) map[string][]T {
	return {
		'k': [x, x]
	}
}

fn fixed[T](x T) [2]T {
	return [x, x]!
}

fn main() {
	println((give(Point{1}) or { panic(err) })[..1].str())
}
