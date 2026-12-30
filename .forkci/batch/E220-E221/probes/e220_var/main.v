import draw.zone
import holder

fn main() {
	println(zone.Item{}.b)
	any := holder.Any(holder.make())
	println(holder.text(any))
}
