module main

import holder
import shapes as zone

fn main() {
	r := holder.rows()
	println('${r.plain.len} ${sizeof(r)} ${zone.limit}')
}
