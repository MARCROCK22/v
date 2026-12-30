import shapes
import shapes as sh
import shapes { list }

struct Shape {
	s string
}

fn main() {
	f := shapes.name_of[[]Shape]
	println(f() == shapes.name_of[[]Shape]())
	g := sh.name_of[[]shapes.Shape]
	println(g() == shapes.name_of[[]shapes.Shape]())
	h := list[[]Shape]
	println(h([Shape{'a'}])[0][0].s)
	k := list[[]sh.Shape]
	println(k([sh.Shape{4}])[0][0].n)
	m := list[map[string]shapes.Shape]
	println(m({
		'k': shapes.Shape{5}
	})[0]['k'].n)
}
