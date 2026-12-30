module shapes

pub struct Row {
pub:
	same  [3]int = [3]int{init: 7}
	count [3]int = [3]int{init: index + 1}
	name  string
}

pub struct Grid {
pub:
	row Row
	id  int
}
