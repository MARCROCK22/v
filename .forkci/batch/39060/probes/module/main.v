import boxes

fn main() {
	b := boxes.Boxed[string]{}
	println(b.kind[bool]())
}
