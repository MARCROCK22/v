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

@[params]
struct Item {
	size int = Box{value: 4}.value
}

fn size_of(item Item) int {
	return item.size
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
	println(size_of())
}
