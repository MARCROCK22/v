const inc = add_mut

fn add_mut(mut l []int) {
	l << 7
}

fn main() {
	mut l := []int{}
	inc(mut l)
	if l.len == 1 {
		inc := fn (l []int) int {
			return l.len * 10
		}
		println(inc(l))
	}
	inc(mut l)
	println(l)
}
