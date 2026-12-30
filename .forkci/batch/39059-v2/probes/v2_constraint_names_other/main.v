interface Container[T] {
	get() T
}

interface Named {
	name string
}

struct User {
	name string
}

struct Box[T] {
	item T
}

fn (b Box[T]) get() T {
	return b.item
}

fn names[C Container[T], T Named](list ...C) string {
	mut text := ''
	for c in list {
		text += c.get().name
	}
	return text
}

fn main() {
	println(names(Box[User]{User{'a'}}, Box[User]{User{'b'}}))
}
