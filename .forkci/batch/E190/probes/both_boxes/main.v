import mid
import value

struct Box[T] {
	q T
}

fn main() {
	println(mid.wrap(Box[int]{ q: 3 }).v.q)
	println(mid.wrap(value.Box[int]{ v: 4 }).v.v)
	println(mid.list(value.Box[int]{ v: 5 })[0].v)
}
