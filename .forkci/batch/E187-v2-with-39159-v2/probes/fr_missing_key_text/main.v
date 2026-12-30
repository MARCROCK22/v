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
	size string = Box{value: 'x'}.value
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
	items := map[string]Item{}
	println(items['a'].size)
}
