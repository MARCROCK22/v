import mid
import value

struct Box[T] {
	q T
}


fn main() {
	b := Box[value.Box[int]]{ q: value.Box[int]{ v: 6 } }
	println(mid.list(b)[0].q.v)
	println(mid.own())
}
