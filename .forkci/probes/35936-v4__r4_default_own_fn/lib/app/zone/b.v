module zone

import lib.zone

pub fn made() string {
	o := Opt{}
	return '${o.n} ${zone.number()}'
}
