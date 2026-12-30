import mid
import value

fn main() {
	g := mid.G[int]{ p: mid.Pair[int, value.Item]{ a: 1, b: value.Item{ x: 6 } } }
	h := mid.Own[int]{ p: mid.Pair[int, mid.Item]{ a: 1, b: mid.Item{ id: 7 } } }
	println('${g.p.b.x} ${h.p.b.id}')
}
