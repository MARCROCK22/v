struct Row {
	same  [3]int = [3]int{init: 7}
	count [3]int = [3]int{init: index + 1}
	name  string
}

__global first = Row{
	name: 'a'
}

__global second Row

fn main() {
	println(first.same[1])
	println(first.count[2])
	println(second.count[2])
}
