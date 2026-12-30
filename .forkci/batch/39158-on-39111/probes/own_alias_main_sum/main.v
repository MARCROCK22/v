import other

type Box[T] = T | string

fn main() {
	println(other.f())
	m := Box[int]('sum')
	println(m is string)
}
