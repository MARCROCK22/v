type Value = []int | int

fn show(mut v Value, w Value) {
	if mut v is []int {
		v << 3
		println(v.str())
	}
	if w is []int {
		println(w.str())
	}
}

fn main() {
	mut v := Value([1, 2])
	show(mut v, Value([5]))
}
