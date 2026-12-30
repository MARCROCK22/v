import calc

fn main() {
	calc.run()
	mut m := map[string]int{}
	calc.act(mut m, 'a')
	calc.act(mut m, 'b')
	println(m)
}
