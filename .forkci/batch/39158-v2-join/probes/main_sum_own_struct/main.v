import other

type Box[T] = T | string

fn main() {
	b := Box[int]('sum')
	println(b is string)
	println(other.f())
}
