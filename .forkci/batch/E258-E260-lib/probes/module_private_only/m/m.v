module m

const table = {
	'k': 3
}
const inner = table['k']

pub fn value() int {
	return inner + if has { 1 } else { 0 }
}

const has = 'k' in table
