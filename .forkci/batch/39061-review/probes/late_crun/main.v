import holder
import near

fn main() {
	s := near.same(holder.get())
	println('${s.label} ${s.id} ${near.count()}')
	println('one')
}
