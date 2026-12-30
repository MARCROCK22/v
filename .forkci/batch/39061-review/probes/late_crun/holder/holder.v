module holder

import maps.zone

pub fn get() zone.Shared {
	return zone.Shared{'a', 1}
}
