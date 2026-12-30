module zone

import lib.zone

pub const limit = 77
pub const twice = zone.limit * 3

pub struct Cfg {
pub:
	limit int   = zone.limit + 1
	list  []int = [zone.limit, limit]
}

pub fn own() string {
	return 'app'
}

pub fn gen[T](x T) string {
	return '${x} ${zone.limit} ${limit} ${zone.own()} ${own()}'
}

pub fn low_cfg() zone.Cfg {
	return zone.Cfg{}
}

pub fn low_gen() string {
	return zone.gen('g')
}
