module zone

pub const limit = 77
pub const text = 'own'
pub const table = [7, 8]!

pub enum Level {
	low  = 3
	high = 9
}

pub fn number() int {
	return 70
}

pub fn pair() string {
	return 'two'
}

pub struct Opt {
pub:
	n int   = zone.limit
	f int   = zone.number()
	e Level = zone.Level.high
}

pub struct Sum {
pub:
	n int   = zone.limit + zone.number() * 2
	l []int = [zone.limit, int(zone.Level.high)]
}
