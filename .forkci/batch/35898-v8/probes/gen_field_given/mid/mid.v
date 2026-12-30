module mid

import value { Box, Color, Id, Item, Value }

pub struct G[T] {
pub:
	t T
	i Item
	r Value
	l []Value
	m map[string]Value
	d Id
	c Color
	b Box[T]
	f fn (Value) string = unsafe { nil }
	p &Item             = unsafe { nil }
}
