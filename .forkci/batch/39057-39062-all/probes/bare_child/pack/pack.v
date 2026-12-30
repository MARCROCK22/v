module pack

import zone

pub fn get() zone.Shared {
	return zone.make()
}
