module main

import cfg

const count = $if cfg.level == 5 { u8(3) } $else { u8(4) }
const more = count + 1

fn main() {
	$if count == 3 {
		println('three')
	}
	$if more == 4 {
		println('four')
	} $else {
		println('wrong')
	}
}
