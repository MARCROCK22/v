import mid

struct Item {
	q int
}

fn main() {
	o := mid.Own[int]{ p: mid.Pair[int, Item]{ a: 1, b: Item{ q: 7 } } }
	println(o.p.a)
}
