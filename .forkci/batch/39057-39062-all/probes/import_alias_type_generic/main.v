import holder
import draw.shapes as zone

fn same[T](value T) T {
	return value
}

fn main() {
	s := holder.get()
	mut c := same(s)
	c.id++
	println('${c.label} ${c.id} ${zone.count()}')
}
