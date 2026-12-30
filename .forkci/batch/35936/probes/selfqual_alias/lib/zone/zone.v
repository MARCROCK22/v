module zone

pub const limit = 5
pub const twice = zone.limit * 2

pub struct Cfg {
pub:
	limit int   = zone.limit
	list  []int = [zone.limit, zone.twice]
}

pub fn own() string {
	return 'low'
}

pub fn gen[T](x T) string {
	return '${x} ${zone.limit} ${zone.own()}'
}

pub fn make() Cfg {
	return Cfg{}
}
