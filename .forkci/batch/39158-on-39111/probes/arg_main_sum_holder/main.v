import other

type Box[T] = T | string

fn main() {
	b := Box[int]('sum')
	h := other.Holder[Box[int]]{
		v: b
	}
	println(h.v is string)
	println(other.f())
}
