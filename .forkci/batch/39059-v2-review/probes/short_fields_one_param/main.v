struct Receiver {
	n int = 7
}

struct Box[T] {
	name string
	item T
}

fn (r Receiver) many[T](list Box[T]) string {
	return '${T.name} 1 ${list.name} ${list.item}'
}

fn main() {
	r := Receiver{}
	println(r.many(name: 'a', item: 1))
}
