import holder
import maps.zone
import middle

fn main() {
	value := zone.Shared{"x", 1}
	println(value.text())
	println(holder.get().id)
	middle.run()
}
