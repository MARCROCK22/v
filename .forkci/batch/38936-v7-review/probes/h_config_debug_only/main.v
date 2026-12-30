module main

import conf

fn main() {
	$if conf.debug {
		println('debug')
	}
	println('end')
}
