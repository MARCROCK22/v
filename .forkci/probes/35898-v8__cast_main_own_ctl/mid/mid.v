module mid

import value { Value }

pub fn conv[T](k int) T {
	_ := Value(1)
	b := if k == 0 { T('x') } else { T(true) }
	return b
}
