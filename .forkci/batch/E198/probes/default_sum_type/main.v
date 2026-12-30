import shapes

type Value = shapes.Row | int

interface Named {
	name string
}

fn main() {
	v := Value(shapes.Row{})
	if v is shapes.Row {
		println(v.count[2])
	}
	n := Named(shapes.Row{ name: 'n' })
	println(n.name)
}
