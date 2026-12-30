module third

import lib.app.zone

pub fn report() string {
	return zone.next().str()
}
