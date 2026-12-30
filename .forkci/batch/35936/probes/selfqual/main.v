module main

import sub.third.zone
import lib.zone as low
import lib.app.zone as mid

fn main() {
	println('${low.limit} ${low.twice} ${mid.limit} ${mid.twice} ${zone.limit} ${zone.twice}')
	println(zone.gen(1))
	println(mid.gen('m'))
	println(low.gen(1.5))
	println(zone.cfgs())
	c := mid.Cfg{}
	d := low.Cfg{}
	println('${c.limit} ${c.list} ${d.limit} ${d.list} ${low.make().limit}')
}
