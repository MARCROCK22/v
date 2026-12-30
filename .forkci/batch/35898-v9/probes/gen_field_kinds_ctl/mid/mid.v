module mid

import value { Box, Color, Id, Item, Value }

pub struct G[T] {
pub:
	t T
	i Item              = Item{}
	o ?Value            = Value{}
	m map[string]Value  = {
		'a': Value(1)
	}
	d Id                = Id(4)
	c Color             = Color.blue
	b Box[T]            = Box[T]{}
	f fn (Value) string = value.name
	p &Item             = &Item{}
}
