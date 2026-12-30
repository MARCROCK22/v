module maker

import boxes

struct Local {
	size int
	name string
}

const zz = Local{
	size: 99
	name: 'maker'
}

pub fn make() string {
	b := boxes.Box{}
	return '${b.n} ${b.s} ${zz.size}'
}
