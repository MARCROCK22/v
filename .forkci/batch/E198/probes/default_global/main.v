import shapes

__global first = shapes.Row{
	name: 'a'
}

__global second shapes.Row

fn main() {
	println(first.same[1])
	println(first.count[2])
	println(second.count[2])
}
