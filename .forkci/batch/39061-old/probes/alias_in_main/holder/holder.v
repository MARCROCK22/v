module holder

import a.zone

pub fn get() zone.Shared {
	return zone.shared_value()
}
