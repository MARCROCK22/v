module lib

import value { Own }

pub fn f() int {
	return Own{}.name + 2
}
