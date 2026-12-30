module main

import lib.app.zone


fn main() {
	for line in zone.report() {
		println(line)
	}
}
