import other

type Box[T] = T | string

fn main() {
	b := Box[int]('sum')
	println(other.same[Box[int]](b) is string)
	println(other.list[Box[int]](b)[0] is string)
	println(other.f())
}
