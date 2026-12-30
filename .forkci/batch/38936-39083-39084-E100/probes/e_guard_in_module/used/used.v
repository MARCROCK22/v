module used

import cfg

$if cfg.level == 4 {
	fn init() {
		println('init')
	}
}

pub fn text() string {
	return 'used'
}
