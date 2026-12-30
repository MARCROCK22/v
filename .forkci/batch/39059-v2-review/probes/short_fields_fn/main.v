struct Box[T] {
	name string
	item T
}

fn many[T](list ...Box[T]) string {
	return '${T.name} ${list.len} ${list[0].name} ${list[0].item}'
}

fn main() {
	println(many(item: 1, name: 'a'))
}
