struct Box {
	v fn ([]int) int = fn (nums []int) int {
		f := fn [nums] (i int) int {
			return nums[i] + nums.len
		}
		return f(1)
	}
}

fn main() {
	b := Box{}
	println(b.v([1, 2, 3]))
}
