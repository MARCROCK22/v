import shapes

struct Shape {
	n int
}

fn local[A](a A) {
	h := shapes.new(a)
	f := h.names[Shape]
	println(f(Shape{1}))
	g := h.names[shapes.Shape]
	println(g(shapes.Shape{}))
}

fn main() {
	shapes.run(1.5)
	shapes.run('s')
	shapes.run(Shape{2})
	local(1.5)
	local(Shape{3})
}
