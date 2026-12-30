import shapes

fn main() {
	r := &shapes.Row{}
	println(r.same[2])
	println(r.count[2])
	q := &shapes.Row{
		name: 'a'
	}
	println(q.count[1])
}
