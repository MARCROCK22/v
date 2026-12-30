module main

import json2
import lib.app.zone

fn main() {
	v := zone.Any(zone.Shared{})
	println(v.type_name())
	println(json2.encode(v))
	println(json2.encode(zone.Shared{}))
	zone.fail() or { println('${err.type_name()} ${err is zone.Failed} ${err.msg()}') }
	println(v)
}
