struct Pair {
	values [2]int
}

fn sum(l [2]int) int {
	return l[0] + l[1]
}

fn main() {
	mut a := [1, 2]
	mut kept := [][2]int{}
	mut last := [0, 0]!
	for mut x in a {
		kept << [x, x]!
		kept << Pair{[x, 9]!}.values
		last = [x, 8]!
		println(sum([x, 1]!))
		println(sum(last))
		named := {
			'k': [x, 7]!
		}
		println(named['k'])
		println([x]!)
		x++
	}
	println(kept)
	println(last)
	println(a)
}
