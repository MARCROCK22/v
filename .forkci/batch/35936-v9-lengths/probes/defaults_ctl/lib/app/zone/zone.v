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

pub const word = 'app'

pub fn made() int {
	return 70
}

pub struct Conf {
pub mut:
	a int             = outer.limit
	b int             = limit
	c string          = outer.word
	d outer.Level        = outer.Level.high
	e Level           = .high
	f int             = outer.made()
	g []int           = [outer.limit, limit]
	h map[string]int  = {
		'x': outer.limit
	}
	i [outer.limit]int   = [outer.limit]int{init: outer.limit}
	j int             = outer.limit * 2 + limit
	k int             = int(sizeof(outer.Pair))
	l outer.Pair         = outer.Pair{
		a: 1
	}
	m ?int            = outer.limit
	n string          = '${outer.limit}'
}

pub fn conf() Conf {
	return Conf{}
}
