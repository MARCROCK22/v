module zone

import lib.zone as outer

pub const limit = 7
pub const twice = outer.limit * 2
pub const narrow = u8(outer.limit) + 1
pub const wide = sizeof(outer.Pair) + 1

pub enum Level {
	low  = 3
	high = 9
}

pub struct Pair {
pub mut:
	a u8
	b u8
	c u8
}

pub struct Item {
pub:
	a outer.Pair
	b Pair
	c outer.Level
}

pub fn kinds[T](x T) string {
	mut s := ''
	$for f in T.fields {
		$if f.typ is outer.Pair {
			s += '${f.name}:low '
		} $else $if f.typ is Pair {
			s += '${f.name}:own '
		} $else $if f.typ is outer.Level {
			s += '${f.name}:level '
		}
	}
	$if T is Item {
		s += 'item'
	}
	return s
}
