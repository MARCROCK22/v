module user

import x.zone

pub fn report() string {
	s := zone.shared_value()
	return '${s.name} ${s.n} ${zone.limit}'
}

pub fn value() zone.Shared {
	return zone.shared_value()
}
