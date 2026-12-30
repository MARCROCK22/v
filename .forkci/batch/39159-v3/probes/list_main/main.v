import other

struct Box[T] {
	q T
	n string
}

fn take(b Box[int]) string {
	return '${b.q} ${b.n}'
}

fn f() string {
	l := [Box[int]{ q: 4, n: 'a' }]
	return '${l[0].q} ${l[0].n}'
}

fn main() {
	println(f())
	println(other.g())
	println(take(Box[int]{ q: 1, n: 'm' }))
}
