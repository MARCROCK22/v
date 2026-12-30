import shapes

struct Own {
	b shapes.Box[string]
}

fn main() {
	println(shapes.Box[int]{}.shape.name())
	println(shapes.Box[string]{v: "a"}.shape.name())
	println(shapes.HasBox{}.box.shape.name())
	println(Own{}.b.shape.name())
}
