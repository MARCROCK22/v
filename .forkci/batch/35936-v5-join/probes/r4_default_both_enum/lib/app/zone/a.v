module zone

pub enum Level {
	low  = 3
	high = 9
}

pub struct Opt {
pub:
	n Level = zone.Level.high
}
