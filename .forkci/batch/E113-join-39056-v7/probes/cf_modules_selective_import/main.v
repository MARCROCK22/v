import shapes { Holder, Shape }

struct P {
	a int
	b string
}

fn main() {
	h := Holder[Shape]{
		value: Shape{'q', 1}
	}
	$for field in P.fields {
		f := h.names[Shape]
		println(field.name + ' ' + (f(Shape{}) == '${sizeof(Shape)},${sizeof(Shape)}').str())
	}
}
