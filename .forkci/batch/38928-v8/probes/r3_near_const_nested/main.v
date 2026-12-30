import shapes

const default_width = 800

fn main() {
	i := shapes.Outer{}.item
	b := i.b or { panic("none") }
	println("${i.width} ${i.half} ${i.a.n} ${b.n}")
	println(default_width)
}
