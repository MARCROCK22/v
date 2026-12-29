import json2
import other

fn main() {
	println(other.describe(other.Error(1)))
	println(json2.decode[int]('3')!)
}
