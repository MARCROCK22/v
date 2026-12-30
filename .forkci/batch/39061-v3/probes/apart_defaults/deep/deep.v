module deep

import holder
import draw.shapes as zone

fn fresh_of[T](_ T) T {
	return T{}
}


fn same[T](value T) T {
	return value
}

pub fn run() {
	old := holder.conf()
	fresh := fresh_of(old)
	list := [fresh, fresh_of(old)]
	println('${fresh.text()} ${old.size} ${old.made} ${zone.count()}')
	println('${list.len} ${list[1].made} ${list[0].row.len}')
}
