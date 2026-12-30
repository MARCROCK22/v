struct Row {
	same [3]int = [3]int{init: 7}
	name string
}

fn main() {
	r := Row{
		name: 'a'
	}
	println(r.same[1])
}
