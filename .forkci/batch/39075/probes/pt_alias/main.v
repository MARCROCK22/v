type Nums = []int

fn show(mut o ?Nums) {
	if o != none {
		println(o)
		println('${o}')
		println(o.len)
	}
}

fn main() {
	mut o := ?Nums(Nums([1, 2]))
	show(mut o)
}
