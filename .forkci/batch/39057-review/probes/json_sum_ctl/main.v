import x.json2
import right

struct Mine {
	n int
}

type Any = Mine | right.Item | string

fn main() {
	println(json2.encode(Any(right.Item{ b: 3 })))
	println(json2.encode(Any(Mine{ n: 4 })))
	println(json2.encode([Any(Mine{ n: 5 }), Any('x')]))
}
