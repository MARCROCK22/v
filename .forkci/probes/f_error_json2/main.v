import other
import x.json2

fn main() {
	_ = other.touch()
	println(json2.decode[int]('3')!)
}
