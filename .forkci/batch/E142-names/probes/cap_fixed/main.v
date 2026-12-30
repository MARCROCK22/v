struct Box {
	v fn (int) int = fn (n int) int {
		nums := [n, 2, 3]!
		f := fn [nums] () int {
			return nums[0] + nums[2]
		}
		return f()
	}
}

fn main() {
	b := Box{}
	println(b.v(4))
}
