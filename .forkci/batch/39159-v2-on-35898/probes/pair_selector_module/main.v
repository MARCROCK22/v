import other

struct Pair[A, B] {
	q A
	r B
	s int
}

fn take(p Pair[int, string]) string {
	return '${p.q} ${p.r} ${p.s}'
}

fn main() {
	println(other.f())
	println(take(Pair[int, string]{ q: 1, r: 'm', s: 2 }))
}
