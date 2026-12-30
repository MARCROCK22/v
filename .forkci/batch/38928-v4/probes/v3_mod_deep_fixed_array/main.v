import shapes

fn main() {
	s := shapes.Item{}.shape
	if s is [2]shapes.Style {
		println(s[1].v)
	}
}
