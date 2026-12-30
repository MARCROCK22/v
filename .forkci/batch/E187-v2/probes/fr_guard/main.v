interface Named {
	name() string
}

struct Person {
	name string
}

struct Box[T] {
	value T
}

fn (b Box[T]) name() string {
	return b.value.name
}

struct Item {
	size int = Box{value: 4}.value
}

fn find(ok bool) ?Item {
	if ok {
		return Item{}
	}
	return none
}

fn same[T](value T) T {
	return value
}

fn main() {
	println(same(1))
	named := Named(Box{
		value: Person{
			name: 'p'
		}
	})
	println(named.name())
	if item := find(true) {
		println(item.size)
	}
}
