import other

struct Item {
	n int = 3
}

struct Crate[T] {
	q T
	n string
}

fn take(b Crate[Item]) string {
	return '${b.q.n} ${b.n}'
}

fn main() {
	println(other.f())
	println(take(Crate[Item]{ q: Item{ n: 4 }, n: 'm' }))
}
