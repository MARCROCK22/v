import shapes

fn main() {
	t := shapes.Table{}
	println(t.same[1][2])
	println(t.inner[1][2])
	println(t.inner[1][0])
	println(t.outer[1][0])
	println(t.outer[1][1])
}
