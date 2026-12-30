module main

import cfg

fn main() {
	name := $if cfg.level == 4 { 'four' } $else { 'else' }
	println(name)
	println($if cfg.doubled == 10 { 1 } $else { 2 })
}
