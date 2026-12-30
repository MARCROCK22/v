import mid

struct Box[T] {
	q T
	n string
}

fn take(b Box[int]) string {
	return '${b.q} ${b.n}'
}

fn main() {
	println(mid.f())
	println(take(Box[int]{ q: 1, n: 'm' }))
}
