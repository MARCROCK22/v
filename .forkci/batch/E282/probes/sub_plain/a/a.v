module a

import x.b

pub fn make(v int) b.Box[int] {
	return b.Box[int]{
		value: v
	}
}
