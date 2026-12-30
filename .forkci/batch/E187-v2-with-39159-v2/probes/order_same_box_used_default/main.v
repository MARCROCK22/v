import shapes

struct Box[T] {
	q T
}

fn read(b Box[int]) int {
	return b.q
}

fn main() {
	items := map[string]shapes.Item{}
	println(items['a'].size)
	println('${Box[int]{ q: 1 }.q}')
	println(read(Box[int]{ q: 2 }))
}
