import os
import other

struct Box[T] {
	q T
	n string
}

fn take(b Box[int]) string {
	return '${b.q} ${b.n}'
}

fn f() string {
	b := if os.args.len > 0 { Box[int]{ q: 4, n: 'a' } } else { Box[int]{ q: 5, n: 'b' } }
	return '${b.q} ${b.n}'
}

fn main() {
	println(f())
	println(other.g())
	println(take(Box[int]{ q: 1, n: 'm' }))
}
