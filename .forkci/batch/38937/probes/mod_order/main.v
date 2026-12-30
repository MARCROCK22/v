import m



fn main() {
	b := m.Box{}
	println(m.log().len)
	mut l := m.log().clone()
	l.sort()
	println(l)
	o := m.Outer{y: 5}
	println(m.log().len)
	println(o.y)
	println(b.b.len)
}
