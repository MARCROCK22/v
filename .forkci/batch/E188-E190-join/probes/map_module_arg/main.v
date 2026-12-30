import mid
import value

struct Box[T] {
	q T
}


fn main() {
	b := Box[value.Box[int]]{ q: value.Box[int]{ v: 6 } }
	println(mid.by_name(b)['a'].q.v)
	println(mid.own())
}
