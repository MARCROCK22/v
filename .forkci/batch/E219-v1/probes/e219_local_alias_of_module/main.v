import shapes

type Mine[T] = shapes.Holder[T]

struct Outer {
	Mine[string]
}

fn main() {
	mut m := Outer{}
	m.set('ana')
	println(m.get())
	println(m.name())
}
