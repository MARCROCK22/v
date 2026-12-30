module main

import cfg

fn main() {
	base := 1
	add := fn [base] (n int) int {
		$if cfg.level == 5 {
			return n + base
		}
		return n
	}
	println(add(2))
}
