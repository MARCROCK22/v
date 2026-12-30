module zone

import lib.zone

pub fn made() string {
	o := Opt{}
	return '${int(o.n)} ${zone.number()}'
}
