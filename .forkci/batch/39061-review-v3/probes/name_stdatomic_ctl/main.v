import sync.stdatomic
import near

fn main() {
	mut c := stdatomic.new_atomic(5)
	c.add(2)
	println('${c.load()} ${near.count()}')
}
