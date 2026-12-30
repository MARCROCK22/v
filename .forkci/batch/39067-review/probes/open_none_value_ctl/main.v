struct Slot[T] {
	item ?T
	tag  string
}

fn (s Slot[T]) kind() string {
	return '${T.name} ${s.tag}'
}

fn make[T](x T) string {
	s := Slot{
		item: none
		tag:  '${x}'
	}
	return s.kind()
}

fn main() {
	println(make(2))
}
