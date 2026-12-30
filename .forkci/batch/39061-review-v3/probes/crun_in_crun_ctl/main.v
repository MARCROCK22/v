import os
import holder
import near

fn main() {
	s := near.same(holder.get())
	println('${s.label} ${s.id} ${near.count()}')
	v := os.getenv('V')
	result := os.execute('${v} crun inner/inner.v')
	println(result.output.trim_space())
}
