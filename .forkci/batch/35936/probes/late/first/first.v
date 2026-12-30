module first

import lib.zone

pub fn label() string {
	return zone.shared_value().label
}
