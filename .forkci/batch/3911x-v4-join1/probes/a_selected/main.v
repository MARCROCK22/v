import first { Color }
import second

fn main() {
	mut c := second.Color.blue
	c = second.conv(Color.red)
	println(c)
}
