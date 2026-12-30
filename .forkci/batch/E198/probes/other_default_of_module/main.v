import shapes

fn main() {
	r := shapes.Row{
		name: 'a'
	}
	println(r.same[1])
	println(r.count[2])
	println(shapes.Row{}.same[2])
}
