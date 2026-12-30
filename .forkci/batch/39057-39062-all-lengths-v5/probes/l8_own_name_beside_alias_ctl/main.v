module main

import holder
import shapes as other

fn main() {
	r := holder.rows()
	println('${r.plain.len} ${sizeof(r)} ${other.limit}')
}
