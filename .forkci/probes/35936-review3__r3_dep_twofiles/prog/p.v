module main

import lib.app.zone

fn main() {
	print('[${zone.own_limit(1)} ${zone.low_limit('a')} ${zone.Own{}.n}] ')
}
