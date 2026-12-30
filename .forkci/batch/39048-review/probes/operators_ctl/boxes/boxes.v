module boxes

import sizes

pub struct Box {
pub:
	n int = -sizes.size + (sizes.conf.size * 2)
	b bool = !sizes.ready
	s string = '${sizes.size:03} ${sizes.name}'
	l []int = sizes.conf.next[1..]
	m map[string]int = {
		sizes.name: sizes.size
	}
}
