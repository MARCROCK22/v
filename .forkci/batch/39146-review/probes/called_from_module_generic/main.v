import calc

fn main() {
	mut l := []int{}
	calc.each(['a', 'b'], mut l)
	calc.inc(mut l)
	println(l)
}
