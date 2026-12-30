import mid

struct Case[T] {
	q T
	n string
}

fn take(b Case[int]) string {
	return '${b.q} ${b.n}'
}

fn main() {
	println(mid.f())
	println(take(Case[int]{ q: 1, n: 'm' }))
}
