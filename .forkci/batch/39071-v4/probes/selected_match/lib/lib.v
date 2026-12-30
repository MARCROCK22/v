module lib

import value { Level }

pub fn f(n int) string {
	l := if n == 0 { Level.low } else { Level.high }
	a := match l {
		.low { 'low' }
		.high { 'high' }
	}
	b := match l {
		Level.low { 'low' }
		Level.high { 'high' }
	}
	return '${a} ${b} ${l in [Level.low]} ${l == Level.high} ${l}'
}
