import shapes

fn main() {
	s := shapes.get(false) or { shapes.Square{} }
	println(s is shapes.Square)
}
