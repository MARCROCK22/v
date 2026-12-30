import boxes

fn main() {
	println(boxes.make().kind[bool]())
	println(boxes.Shelf{}.box.kind[int]())
	println(boxes.Boxed[f64]{}.kind[int]())
}
