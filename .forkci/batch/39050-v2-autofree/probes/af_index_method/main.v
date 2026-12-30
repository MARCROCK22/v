fn wrap[T](x T) []T {
	return [x, x]
}

struct Item {
	name string
}

fn (i Item) shown() string {
	return i.name
}

fn show[T](x T) string {
	return wrap(x)[0].shown()
}

fn main() {
	println(show(Item{'a'}))
}
