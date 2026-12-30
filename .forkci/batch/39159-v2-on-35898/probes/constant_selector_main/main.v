import other

struct Box[T] {
	q T
	n string
}

fn take(b Box[int]) string {
	return '${b.q} ${b.n}'
}

const number = Box[int]{ q: 4, n: 'a' }.q

fn f() string {
	return '${number} a'
}

fn main() {
	println(f())
	println(other.g())
	println(take(Box[int]{ q: 1, n: 'm' }))
}
