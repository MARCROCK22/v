module main

import cfg

const n = $match cfg.size {
	6 { 8 }
	$else { 4 }
}

fn main() {
	println(n)
}
