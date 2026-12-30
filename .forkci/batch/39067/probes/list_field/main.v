struct List[T] {
	items []T
}

fn (l List[T]) name() string {
	return '${T.name} ${l.items.len}'
}

fn make[T](x T) string {
	return List{
		items: [x, x]
	}.name()
}

fn main() {
	println(make(2))
	println(make('a'))
}
