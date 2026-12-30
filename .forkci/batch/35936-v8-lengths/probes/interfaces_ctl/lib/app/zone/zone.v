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

pub interface Named {
	name() string
mut:
	pair outer.Pair
	own  Pair
}

pub struct Tool {
pub mut:
	pair outer.Pair
	own  Pair
}

pub fn (t Tool) name() string {
	return 'tool'
}

pub type Any = outer.Pair | Pair | outer.Level | Level

pub fn show(n Named) string {
	return '${n.name()} ${n.pair.b} ${n.own.c} ${n is Tool}'
}

pub fn far(n outer.Named) string {
	return '${n.name()} ${n.pair.b}'
}

pub fn which(a Any) string {
	return match a {
		outer.Pair { 'low pair' }
		Pair { 'own pair' }
		outer.Level { '${a}' }
		Level { 'own level' }
	}
}

pub fn low_level() Any {
	return Any(outer.Level.low)
}

pub fn low_pair() Any {
	return Any(outer.Pair{})
}
