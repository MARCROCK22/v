import shapes

fn main() {
	s := shapes.Item{}.shape
	if s is shapes.Box[int] {
		println(s.v)
	}
	mut i := shapes.Item{}
	i.shape = shapes.Square{}
	println(i.shape is shapes.Square)
}
