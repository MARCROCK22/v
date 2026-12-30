struct Box[T] {
	name string
	item T
}

fn many[T](list ...Box[T]) string {
	return '${T.name} ${list.len}'
}

fn main() {
	boxes := [Box[int]{'a', 1}, Box[int]{'b', 2}]
	println(many(boxes))
}
