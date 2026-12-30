import value

struct Box[T] {
	q T
}

struct Item {
	n int = 3
}

fn main() {
	println(Box[Item]{}.q.n)
	println(value.Box[Item]{}.v.n)
	println(value.Box[Item]{}.z)
}
