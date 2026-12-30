module holder

import maps.zone

pub type Any = zone.Item | int

pub fn make() zone.Item {
	return zone.Item{}
}

pub fn text(a Any) string {
	return match a {
		zone.Item { 'item ${a.a}' }
		int { 'int ${a}' }
	}
}
