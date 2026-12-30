import shapes

fn main() {
	default_width := 800
	i := shapes.Item{}
	b := i.b or { panic("none") }
	println("${i.width} ${i.half} ${i.a.n} ${b.n}")
	println(default_width)
}
