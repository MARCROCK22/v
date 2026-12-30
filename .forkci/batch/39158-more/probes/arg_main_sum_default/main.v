import other

type Box[T] = T | string

fn main() {
	h := other.Holder[Box[int]]{}
	println(h.v is int)
	println(other.f())
}
