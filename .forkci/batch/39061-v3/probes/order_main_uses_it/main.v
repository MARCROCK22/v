module main

import lib.zone
import second

fn main() {
	mut item := zone.make()
	item.a = 9
	println("${item.a} ${second.f()}")
}
