import os
import holder
import near

fn main() {
	s := near.same(holder.get())
	println('${s.label} ${s.id} ${near.count()}')
	restart := os.getenv('V3_INTERNAL_RESTART')
	println('[${restart}]')
}
