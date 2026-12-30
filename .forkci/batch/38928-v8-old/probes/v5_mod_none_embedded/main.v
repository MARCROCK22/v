import shapes

fn main() {
	s := shapes.Emb{}.shape
	if s is shapes.Circle {
		println(s.v)
	}
}
