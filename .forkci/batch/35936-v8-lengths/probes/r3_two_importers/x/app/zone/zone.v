module zone

import lib.zone

pub const limit = 3

pub struct Own {
pub mut:
	near [limit]u8
	far  [zone.limit]u8
	n    ?int
}

pub fn sizes() string {
	mut o := Own{}
	n := o.n or {
		o.n = zone.limit
		zone.limit
	}
	return '${o.near.len}/${o.far.len}/${n}'
}
