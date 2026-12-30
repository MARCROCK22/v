module holder

import maps.zone

pub type Any = zone.Item | int

pub struct Box {
pub:
	any Any = zone.Item{}
	alt Any = 5
}

pub fn text(a Any) string {
	return match a {
		zone.Item { 'maps ${a.a}' }
		int { 'int ${a}' }
	}
}

pub fn has[T](a Any) bool {
	return a is T
}

pub fn make() zone.Item {
	return zone.Item{}
}
