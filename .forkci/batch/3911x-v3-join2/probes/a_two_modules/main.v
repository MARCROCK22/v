import first
import second

fn main() {
	mut c := first.Color.blue
	c = second.get()
	println(c)
}
