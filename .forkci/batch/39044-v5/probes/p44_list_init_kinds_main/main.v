fn main() {
	mut a := [1, 2]
	for mut x in a {
		println([2]int{init: x})
		println([]f64{len: 1, init: f64(x)})
		println([][]int{len: 2, init: [x]})
		println([]int{len: 2, init: if index == 0 { x } else { 0 }})
	}
	mut names := ['a', 'b']
	for mut n in names {
		println([]string{len: 2, init: n})
	}
	mut rows := [[1], [2]]
	for mut r in rows {
		l := [][]int{len: 2, init: r}
		println(l)
	}
}
