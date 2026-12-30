module lib

import cfg

const step = cfg.doubled + 1

$if step == 11 {
	pub fn name() string {
		return 'eleven'
	}
} $else {
	pub fn name() string {
		return 'else'
	}
}
