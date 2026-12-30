import calc

fn main() {
	calc.run()
	act := calc.act
	mut m := map[string]int{}
	act(mut m, 'a')
	act(mut m, 'b')
	println(m)
}
