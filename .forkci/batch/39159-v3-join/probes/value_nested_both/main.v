import other

struct Box[T] {
	q T
	n string
}

fn take(b Box[Box[int]]) string {
	return '${b.q.q} ${b.n}'
}

fn main() {
	println(other.f())
	println(take(Box[Box[int]]{ q: Box[int]{ q: 4, n: 'i' }, n: 'm' }))
}
