module main

import holder
import draw.shapes as zone

fn same[T](value T) T {
	return value
}

fn main() {
	value := holder.get()
	println("${typeof(value).name} ${typeof(holder.list()).name} ${typeof(holder.box()).name}")
	println(value)
	println(holder.level())
	println(holder.either(true))
	println(typeof(holder.either(true)).name)
	println(holder.either(true).type_name())
	println(zone.count())
}
