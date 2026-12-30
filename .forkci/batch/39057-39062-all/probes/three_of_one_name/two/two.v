module two

import one
import holder
import draw.zone

fn same[T](value T) T {
	return value
}

pub fn text() string {
	mut a := same(one.get())
	mut b := same(holder.get())
	mut c := same(zone.Shared{2.5})
	a.name += "!"
	b.label += "!"
	c.total++
	return "${a.name} ${b.label} ${c.total}"
}
