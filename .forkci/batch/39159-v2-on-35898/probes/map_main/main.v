import other

struct Box[T] {
	q T
	n string
}

fn take(b Box[int]) string {
	return '${b.q} ${b.n}'
}

fn f() string {
	m := {
		'k': Box[int]{ q: 4, n: 'a' }
	}
	return '${m['k'].q} ${m['k'].n}'
}

fn main() {
	println(f())
	println(other.g())
	println(take(Box[int]{ q: 1, n: 'm' }))
}
