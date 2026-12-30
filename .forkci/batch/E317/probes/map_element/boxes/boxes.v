module boxes

import sizes

const it = 6

const list = [2, 3, 1]

pub fn show() string {
	return '${Box{}.n}'
}

pub struct Box {
pub:
	n []int = list.map(it + 1)
}
