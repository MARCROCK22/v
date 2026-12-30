import other

struct Item {
	n int = 3
}

struct Box[T] {
	q T
	n string
}

fn take(b Box[Item]) string {
	return '${b.q.n} ${b.n}'
}

fn main() {
	println(other.f())
	println(take(Box[Item]{ q: Item{ n: 4 }, n: 'm' }))
}
