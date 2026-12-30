import holder
import near
import box

fn main() {
	s := near.same(holder.get())
	println(box.make().text())
	println('${s.label} ${s.id} ${near.count()}')
}
