module main

import cfg


fn main() {
	$if cfg.off {
		data := $embed_file('missing.bin')
		println(data.len)
	} $else {
		println('none')
	}
}
