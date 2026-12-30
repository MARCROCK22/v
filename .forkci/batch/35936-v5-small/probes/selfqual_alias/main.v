module main

import lib.zone as low
import c.other as zone

fn main() {
	println('${low.limit} ${low.twice} ${zone.limit} ${zone.own()}')
	println(low.gen(1.5))
	d := low.Cfg{}
	println('${d.limit} ${d.list} ${low.make().limit}')
}
