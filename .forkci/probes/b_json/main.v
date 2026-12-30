import other
import json2

fn main() {
	other.touch()
	n := json2.decode[int]('3') or {
		println(err)
		return
	}
	println(n)
	json2.decode[int]('{') or {
		println('failed')
		return
	}
}
