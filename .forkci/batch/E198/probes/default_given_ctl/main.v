import shapes

fn main() {
	r := shapes.Row{
		same:  [1, 2, 3]!
		count: [3]int{init: 9}
	}
	println(r.same[1])
	println(r.count[2])
	p := shapes.Plain{}
	println(p.zeros[2])
	println(p.given[2])
	println(p.list[1])
}
