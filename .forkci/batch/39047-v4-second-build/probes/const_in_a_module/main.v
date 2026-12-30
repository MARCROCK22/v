module main

import geo

struct Item {
	other string
	n     int = 4
}

const here = $zero(Item)
const there = $zero(geo.Item)

fn main() {
	println('${here.n} ${there.n} ${geo.item.n} ${geo.text.len}')
	println(geo.same(geo.item))
	println(here == $zero(Item))
	println(there == geo.item)
}
