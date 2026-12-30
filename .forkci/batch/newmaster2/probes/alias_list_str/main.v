type Nums = []int

fn main() {
	o := ?Nums(Nums([3]))
	if o != none {
		println(o.str())
	}
	println(Nums([3]).str())
}
