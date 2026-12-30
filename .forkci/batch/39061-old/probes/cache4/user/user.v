module user

import lib.zone

pub fn report() string {
	s := zone.shared_value()
	return '${s.label} ${s.id} ${zone.limit} ${zone.number()}'
}

pub fn value() zone.Shared {
	return zone.shared_value()
}
