module n

import m as z

pub comptime fn plus(k int) int {
	return z.size + k
}
