import holder
import near

fn main() {
	unused := 1
	s := near.same(holder.get())
	println('${s.label} ${s.id} ${near.count()}')
}
