type Nums = []int

fn (n Nums) str() string {
	return 'nums ${n.len}'
}

fn show(mut o ?Nums) {
	if o != none {
		println(o.str())
	}
}

fn main() {
	mut o := ?Nums(Nums([1, 2]))
	show(mut o)
}
