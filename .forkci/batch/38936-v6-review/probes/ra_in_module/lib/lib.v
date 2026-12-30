module lib

import cfg

$if cfg.level == 4 {
	fn init() {
		println('init')
	}
}

pub fn get() string {
	return 'main'
}
