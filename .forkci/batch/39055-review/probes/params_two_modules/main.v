import one
import two

fn main() {
	a := one.Runner(one.Task{})
	b := two.Runner(two.Task{})
	println(a.run())
	println(b.run())
}
