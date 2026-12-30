struct List[T] {
	items []T
	tag   string
}

fn (l List[T]) kind() string {
	return '${T.name} ${l.items.len} ${l.tag}'
}

fn make[T](x T) string {
	l := List{
		items: []
		tag:   '${x}'
	}
	return l.kind()
}

fn main() {
	println(make(2))
}
