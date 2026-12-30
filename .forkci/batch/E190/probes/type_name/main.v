import mid
import value

struct Box[T] {
	q T
}

fn main() {
	println(mid.text(Box[int]{ q: 3 }))
	println(mid.text(value.Box[int]{ v: 3 }))
}
