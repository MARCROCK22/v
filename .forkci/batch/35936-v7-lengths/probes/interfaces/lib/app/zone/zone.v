module zone

import lib.zone

pub const limit = 7
pub const twice = zone.limit * 2
pub const narrow = u8(zone.limit) + 1
pub const wide = sizeof(zone.Pair) + 1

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
	pair zone.Pair
	own  Pair
}

pub struct Tool {
pub mut:
	pair zone.Pair
	own  Pair
}

pub fn (t Tool) name() string {
	return 'tool'
}

pub type Any = zone.Pair | Pair | zone.Level | Level

pub fn show(n Named) string {
	return '${n.name()} ${n.pair.b} ${n.own.c} ${n is Tool}'
}

pub fn far(n zone.Named) string {
	return '${n.name()} ${n.pair.b}'
}

pub fn which(a Any) string {
	return match a {
		zone.Pair { 'low pair' }
		Pair { 'own pair' }
		zone.Level { '${a}' }
		Level { 'own level' }
	}
}

pub fn low_level() Any {
	return Any(zone.Level.low)
}

pub fn low_pair() Any {
	return Any(zone.Pair{})
}
