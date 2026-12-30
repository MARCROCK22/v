import shapes

fn main() {
	s := shapes.Item{}.shape or { panic('none') }
	if s is map[[2]int]string {
		println(s.len)
	}
}
