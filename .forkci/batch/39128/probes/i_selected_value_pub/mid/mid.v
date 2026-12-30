module mid

import lib { Mode }

pub fn f() int {
	g := Mode.num
	return g()
}
