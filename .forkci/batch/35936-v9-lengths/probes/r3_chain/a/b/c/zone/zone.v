module zone

import a.b.zone

pub const limit = 4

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

pub fn low_sizes() string {
	return zone.sizes()
}
