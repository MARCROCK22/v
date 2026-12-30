struct Lists {
	lists [2][]int = [2][]int{init: []int{len: 2, init: 6}}
	given [2][]int = [2][]int{init: [4, 5]}
}

fn main() {
	l := Lists{}
	println(l.lists[1].len)
	println(l.lists[1][1])
	println(l.given[1][1])
}
