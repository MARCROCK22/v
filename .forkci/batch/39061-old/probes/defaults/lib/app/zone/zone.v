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

pub const word = 'app'

pub fn made() int {
	return 70
}

pub struct Conf {
pub mut:
	a int             = zone.limit
	b int             = limit
	c string          = zone.word
	d zone.Level        = zone.Level.high
	e Level           = .high
	f int             = zone.made()
	g []int           = [zone.limit, limit]
	h map[string]int  = {
		'x': zone.limit
	}
	i [zone.limit]int   = [zone.limit]int{init: zone.limit}
	j int             = zone.limit * 2 + limit
	k int             = int(sizeof(zone.Pair))
	l zone.Pair         = zone.Pair{
		a: 1
	}
	m ?int            = zone.limit
	n string          = '${zone.limit}'
}

pub fn conf() Conf {
	return Conf{}
}
