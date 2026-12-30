module calc

import base

pub type Adder = fn (mut n []int)

pub const act = Adder(base.add_mut)
