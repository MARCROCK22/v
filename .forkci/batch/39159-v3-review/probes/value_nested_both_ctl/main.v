import other

struct Crate[T] {
	q T
	n string
}

fn take(b Crate[Crate[int]]) string {
	return '${b.q.q} ${b.n}'
}

fn main() {
	println(other.f())
	println(take(Crate[Crate[int]]{ q: Crate[int]{ q: 4, n: 'i' }, n: 'm' }))
}
