fn main() {
	q := chan [2][]string{cap: 1}
	q <- [['a', 'b'], ['c']]!
	x := <-q
	println(x[0].join('-') + x[1][0])
	r := chan [2]map[string]int{cap: 1}
	r <- [{
		'k': 1
	}, {
		'k': 2
	}]!
	y := <-r
	println(y[1]['k'])
}
