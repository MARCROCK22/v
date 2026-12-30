module shapes

pub struct Box[T] {
pub:
	value T
	same  [3]int = [3]int{init: 7}
	count [3]int = [3]int{init: index + 1}
}
