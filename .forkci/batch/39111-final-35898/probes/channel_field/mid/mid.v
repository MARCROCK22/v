module mid

import value { Box }

pub struct G[T] {
pub:
	c chan Box[T]
}
