import shapes

const default_width = 800

fn show() {
	i := shapes.Item{}
	println("${i.width} ${i.half} ${i.a.n}")
}

fn main() {
	show()
	println(default_width)
}
