import lib
import mid

struct Box[T] {
	r int = 5
	q T
}

fn main() {
	println(lib.zero[Box[int]]().r)
	println(lib.Holder[Box[int]]{}.v.r)
	println(lib.f())
	println(mid.text() is string)
}
