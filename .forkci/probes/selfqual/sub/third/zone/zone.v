module zone

import lib.app.zone

pub const limit = 900
pub const twice = zone.limit + limit

pub fn own() string {
	return 'top'
}

pub fn gen[T](x T) string {
	return '${x} ${zone.limit} ${zone.own()} ${zone.gen(x)} ${zone.low_gen()}'
}

pub fn cfgs() string {
	a := zone.Cfg{}
	b := zone.low_cfg()
	return '${a.limit} ${a.list} ${b.limit} ${b.list}'
}
