import shapes

fn main() {
	mut m := shapes.Outer{}
	m.set('ana')
	println(m.get())
	println(m.show())
}
