module boxes

import sizes

const a = 6

const list = [2, 3, 7, 1]

pub fn show() string {
	return '${Box{}.n}'
}

pub struct Box {
pub:
	n []int = list.filter(it < a)
}
