module holder

import maps.zone

pub fn make() zone.Item {
	return zone.Item{}
}

pub fn text(a zone.Item) string {
	return 'item ${a.a}'
}
