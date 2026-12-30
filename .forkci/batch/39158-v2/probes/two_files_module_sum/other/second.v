module other

import mid { Box }

pub fn g() bool {
	b := Box[int]('second')
	return b is string
}
