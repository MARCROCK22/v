module main

import cfg


fn main() {
	n := $if cfg.size == 5 { 1 } $else { 0 }
	println(n)
}
