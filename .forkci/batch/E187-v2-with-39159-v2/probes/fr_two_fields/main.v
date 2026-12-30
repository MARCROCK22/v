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
	more u8 = Box{value: u8(9)}.value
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
	println(items['a'].more)
}
