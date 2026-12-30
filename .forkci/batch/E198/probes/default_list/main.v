import shapes

fn main() {
	rows := []shapes.Row{len: 2}
	println(rows[1].same[0])
	println(rows[1].count[2])
	more := [shapes.Row{}, shapes.Row{ name: 'a' }]
	println(more[1].count[0])
	fixed := [2]shapes.Row{}
	println(fixed[1].same[2])
}
