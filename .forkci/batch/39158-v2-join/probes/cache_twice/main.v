import mid
import other

struct Box[T] {
	q T
}

fn main() {
	println(other.f())
	println(other.f3())
	println(Box[int]{ q: 1 }.q)
	println(mid.text() is string)
}
