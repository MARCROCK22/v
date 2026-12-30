import mid

fn main() {
	o := mid.Own[int]{ p: mid.Pair[int, mid.Item]{ a: 1, b: mid.Item{ id: 7 } } }
	println(o.p.b.id)
}
