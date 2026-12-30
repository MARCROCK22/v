module one

import far.zone

pub fn get() zone.Shared {
	return zone.make()
}
