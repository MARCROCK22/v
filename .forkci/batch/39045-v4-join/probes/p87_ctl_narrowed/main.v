type Value = []int | string

fn show(mut v Value) {
	if v is []int {
		println(v.str())
		println(v)
	}
}

fn main() {
	mut v := Value([1, 2])
	show(mut v)
	mut l := [Value([3])]
	for mut x in l {
		if x is []int {
			println(x.str())
		}
	}
}
