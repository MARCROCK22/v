import shapes

struct Style {
	v []int = [1].map(it + 1)
}

fn main() {
	println(Style{}.v)
	s := shapes.Item{}.shape
	if s is shapes.Circle {
		println(s.style.v)
	}
}
