import draw.field
import holder

fn main() {
	println(field.Item{}.b)
	any := holder.Any(holder.make())
	println(holder.text(any))
}
