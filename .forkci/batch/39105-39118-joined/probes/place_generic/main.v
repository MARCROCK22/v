const n = u8(200)
const sum = n + n

struct Box[T] {
mut:
	data [sum]T
}

fn size[T](b Box[T]) int {
	return b.data.len
}

fn main() {
	b := Box[int]{}
	c := Box[string]{}
	println(size(b) + size(c))
}
