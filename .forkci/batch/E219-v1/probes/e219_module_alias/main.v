import shapes

struct Mine {
	shapes.Boxed[string]
}

fn main() {
	mut m := Mine{}
	m.set('ana')
	println(m.get())
	println(m.name())
}
