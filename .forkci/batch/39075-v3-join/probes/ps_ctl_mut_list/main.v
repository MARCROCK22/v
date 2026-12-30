fn show(mut o []int, mut f [2]int) {
	println(o.str())
	println(f.str())
}

fn main() {
	mut o := [1, 2]
	mut f := [1, 2]!
	show(mut o, mut f)
}
