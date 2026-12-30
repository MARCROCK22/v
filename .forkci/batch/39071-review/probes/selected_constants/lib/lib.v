module lib

import value { Level }

pub const all = [Level.low, Level.high]
pub const one = Level.high
pub const by = {
	Level.high: 'h'
}
pub const n = int(Level.high) + 1

pub fn f() string {
	return '${all} ${int(one)} ${by[Level.high]} ${n}'
}
