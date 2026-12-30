struct Box[T] {
	name string
	item T
}

fn many[T](list Box[T]) string {
	return '${T.name} 1 ${list.name} ${list.item}'
}

fn main() {
	println(many(name: 'a', item: 1))
}
