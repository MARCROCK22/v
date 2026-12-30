struct Box {
	v fn ([]int, int) []int = fn (nums []int, k int) []int {
		return nums.map(fn [k] (it_ int) int {
			return it_ * k
		})
	}
}

fn main() {
	b := Box{}
	println(b.v([1, 2, 3], 3))
}
