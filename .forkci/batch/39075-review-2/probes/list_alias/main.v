type Nums = []int

fn text(mut a ?Nums) string {
	if a != none {
		return '${a} ${a.len}'
	}
	return 'none'
}

fn main() {
	mut p := ?Nums(Nums([1, 2]))
	println(text(mut p))
	p = none
	println(text(mut p))
}
