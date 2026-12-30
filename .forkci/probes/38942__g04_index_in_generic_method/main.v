struct Items {
	list []int
}

fn (items Items) [] (i int) int {
	return items.list[i]
}

struct Box[T] {
	value T
}

fn (b Box[T]) first() int {
	return b.value[0]
}

fn main() {
	println(Box[Items]{Items{[1, 2]}}.first())
}
