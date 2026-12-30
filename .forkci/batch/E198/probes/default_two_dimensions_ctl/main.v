struct Table {
	same  [2][3]int = [2][3]int{init: [3]int{init: 5}}
	inner [2][3]int = [2][3]int{init: [3]int{init: index}}
	outer [2][2]int = [2][2]int{init: [index, 9]!}
}

fn main() {
	t := Table{}
	println(t.same[1][2])
	println(t.inner[1][2])
	println(t.inner[1][0])
	println(t.outer[1][0])
	println(t.outer[1][1])
}
