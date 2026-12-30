module mid

import value { Box }

pub struct G[T] {
pub:
	b Box[Box[Box[T]]]
}
