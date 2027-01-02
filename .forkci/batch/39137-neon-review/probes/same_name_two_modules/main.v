import mod_a
import mod_b

const local_a = mod_a.make()
const local_b = mod_b.make()

fn main() {
	println('${local_a}')
	println('${local_b}')
	println('${mod_a.items}')
	println('${mod_b.items}')
}
