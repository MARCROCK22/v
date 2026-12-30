struct S {
mut:
	a [2]int
}

fn main() {
	q := chan [2]int{cap: 3}
	q <- [1, 2]!
	q <- [3, 4]!
	mut s := S{}
	s.a = <-q
	println(s.a)
}
