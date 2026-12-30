import shapes

fn main() {
	s := shapes.Item{}.list[0]
	if s is map[[2]int]string {
		println(s.len)
	}
}
