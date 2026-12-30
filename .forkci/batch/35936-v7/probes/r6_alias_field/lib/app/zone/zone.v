module zone

import lib.other as zone

pub const limit = 7

pub struct Own {
pub:
	near [limit]u8
	far  [zone.limit]u8
	deep [zone.limit][limit]u8
}

pub fn made() string {
	o := Own{}
	return '${o.near.len} ${o.far.len} ${o.deep.len} ${o.deep[0].len} ${sizeof(Own)}'
}
