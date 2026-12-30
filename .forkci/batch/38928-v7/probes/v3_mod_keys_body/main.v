import shapes

fn main() {
	s := shapes.Shape{}
	if s is map[[2]int]string {
		println(s.len)
	}
}
