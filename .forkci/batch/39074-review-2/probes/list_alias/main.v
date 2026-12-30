type Nums = []int

fn main() {
	f := fn (mut a ?Nums) int {
		h := fn [a] () int {
			v := a or { return -1 }
		return v.len
		}
		return h()
	}
	mut p := ?Nums(Nums([1, 2]))
	println(f(mut p))
	p = none
	println(f(mut p))
}
