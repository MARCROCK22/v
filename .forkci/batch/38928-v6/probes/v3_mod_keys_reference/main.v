import shapes

fn main() {
	s := *shapes.Item{}.shape
	if s is map[[2]int]string {
		println(s.len)
	}
}
