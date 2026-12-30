module lib

import value { Lv }

pub fn f() string {
	l := Lv.high
	return '${int(Lv.high)} ${int(l)}'
}
