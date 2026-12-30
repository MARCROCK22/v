module lib

import cfg

$if cfg.off {
	// a is not there.
	pub fn a() int {
		return 1
	}
} $else {
	// b is there.
	pub fn b() int {
		return 2
	}
}

// c is always there.
pub fn c() string {
	$if cfg.size == 5 {
		return 'five'
	} $else {
		return 'other'
	}
}
