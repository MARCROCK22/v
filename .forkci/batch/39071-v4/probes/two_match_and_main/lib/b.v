module lib

import value { Mode }

pub fn b(m Mode) string {
	return match m {
		Mode.off { 'off' }
		Mode.on { 'on' }
		Mode.other { 'other' }
	}
}

pub fn c() string {
	return b(.on)
}
