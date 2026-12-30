import shapes

fn main() {
	x := shapes.Item{}.v
	println((x or { panic("none") }).r)
}
