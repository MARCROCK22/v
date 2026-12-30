import draw.field
import holder

type Both = field.Item | int

fn main() {
	b := holder.Box{}
	println(holder.text(b.any))
	println(holder.text(b.alt))
	println(holder.text(holder.make()))
	x := Both(field.Item{})
	println(x is field.Item)
	println(holder.has[int](b.any))
}
