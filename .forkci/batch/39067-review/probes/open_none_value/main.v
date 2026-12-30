struct Slot[T] {
	item ?T
	tag  string
}

fn (s Slot[T]) kind() string {
	return '${T.name} ${s.tag}'
}

fn make[T](x T) string {
	return Slot{
		item: none
		tag:  '${x}'
	}.kind()
}

fn main() {
	println(make(2))
}
