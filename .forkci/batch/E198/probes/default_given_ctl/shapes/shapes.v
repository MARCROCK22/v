module shapes

pub struct Row {
pub:
	same  [3]int = [3]int{init: 7}
	count [3]int = [3]int{init: index + 1}
	name  string
}

pub struct Plain {
pub:
	zeros [3]int = [3]int{}
	given [3]int = [4, 5, 6]!
	list  []int  = []int{len: 2, init: index + 8}
}
