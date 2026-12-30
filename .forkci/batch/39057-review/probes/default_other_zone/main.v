import draw.zone
import holder

type Both = zone.Item | int

fn main() {
	b := holder.Box{}
	println(holder.text(b.any))
	println(holder.text(b.alt))
	println(holder.text(holder.make()))
	x := Both(zone.Item{})
	println(x is zone.Item)
	println(holder.has[int](b.any))
}
