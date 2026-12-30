module zone

import lib.zone as low

pub fn made() string {
	o := Opt{}
	return '${o.n} ${low.number()}'
}
