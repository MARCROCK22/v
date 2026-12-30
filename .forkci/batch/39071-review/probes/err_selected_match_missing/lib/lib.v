module lib

import value { Level }

pub fn f() string {
	return match Level.low {
		.low { 'low' }
	}
}
