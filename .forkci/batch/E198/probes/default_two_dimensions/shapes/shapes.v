module shapes

pub struct Table {
pub:
	same  [2][3]int = [2][3]int{init: [3]int{init: 5}}
	inner [2][3]int = [2][3]int{init: [3]int{init: index}}
	outer [2][2]int = [2][2]int{init: [index, 9]!}
}
