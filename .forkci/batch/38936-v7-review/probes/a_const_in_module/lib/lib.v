module lib

import cfg

pub const n = $if cfg.off { 8 } $else { 4 }

pub fn get() int {
	return n + 1
}
