import shapes

fn main() {
	s := shapes.Item{}.shape
	if s is shapes.Circle {
		x := s.v
		println((x or { panic("none") }).r)
	} else {
		println("no variant")
	}
	mut i := shapes.Item{}
	i.shape = shapes.Square{}
	println(i.shape is shapes.Square)
}
