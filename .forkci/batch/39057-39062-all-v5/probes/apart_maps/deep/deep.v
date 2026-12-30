module deep

import holder
import draw.shapes as zone

fn same[T](value T) T {
	return value
}

pub fn run() {
	mut table := same(holder.table())
	table['n'] = holder.get()
	table['n'].id = 6
	mut sum := 0
	for _, item in table {
		sum += item.id
	}
	first := table['k'] or { holder.get() }
	missing := table['x'].label
	println('${sum} ${first.label} [${missing}] ${table.len} ${zone.count()}')
}
