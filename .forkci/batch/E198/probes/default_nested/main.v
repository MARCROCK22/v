import shapes

fn main() {
	g := shapes.Grid{
		id: 1
	}
	println(g.row.same[1])
	println(g.row.count[2])
	println(shapes.Grid{}.row.count[1])
}
