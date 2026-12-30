module main

import geo

const area = geo.width * geo.width
const both = geo.area - geo.width * geo.width + 5

fn main() {
	println(area)
	println(geo.area)
	println(both)
}
