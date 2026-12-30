module deep

import holder
import draw.shapes as zone

fn same[T](value T) T {
	return value
}

pub fn run() {
	mut list := same(holder.list())
	list << holder.get()
	list[0].id = 8
	names := list.map(it.label + it.id.str())
	big := list.filter(it.id > 2)
	copied := list.clone()
	mut sorted := list.clone()
	sorted.sort(a.id < b.id)
	mut sum := 0
	for item in list {
		sum += item.id
	}
	for mut item in list {
		item.id++
	}
	println('${names} ${big.len} ${copied[1].label} ${sorted[0].id} ${sum} ${list.last().id} ${zone.count()}')
	fixed := same(holder.fixed())
	println('${fixed.len} ${fixed[2].id} ${fixed[1].text()}')
}
