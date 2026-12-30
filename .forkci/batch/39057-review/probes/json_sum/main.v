import x.json2
import right

struct Item {
	n int
}

type Any = Item | right.Item | string

fn main() {
	println(json2.encode(Any(right.Item{ b: 3 })))
	println(json2.encode(Any(Item{ n: 4 })))
	println(json2.encode([Any(Item{ n: 5 }), Any('x')]))
}
