type Nums = []int

fn set(mut o ?Nums) {
	o = Nums([7, 8])
}

fn main() {
	mut o := ?Nums(Nums([1]))
	set(mut o)
	if v := o {
		println(v.len)
	}
}
