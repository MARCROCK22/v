module main

import maps.zone
import user
import holder

fn main() {
	println('${sizeof(zone.Row)} ${holder.show()} ${user.show()}')
}
