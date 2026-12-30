import shapes

const size = 10

fn main() {
	s := shapes.Item{}.shape
	if s is shapes.Circle {
		println("${s.v} ${s.w}")
	}
	println(size)
}
