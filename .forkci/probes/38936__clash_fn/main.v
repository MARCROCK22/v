module main

import sites

fn main() {
	sites.plain()
	sites.run[int]()
	println(sites.own().len > 0)
}
