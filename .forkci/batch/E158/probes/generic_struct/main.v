import units

type Degree = string

fn main() {
	mut h := units.Holder[Degree]{}
	h.add(Degree('a'))
	println(h.has(Degree('a')))
	println(h.has(Degree('b')))
}
