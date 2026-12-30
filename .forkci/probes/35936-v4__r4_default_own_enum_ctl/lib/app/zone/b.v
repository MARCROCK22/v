module zone

import lib.zone as low

pub fn made() string {
	o := Opt{}
	return '${int(o.n)} ${low.number()}'
}
