import calc

fn main() {
	mut l := []int{}
	calc.each(['a', 'b'], mut l)
	calc.add_mut(mut l)
	println(l)
}
