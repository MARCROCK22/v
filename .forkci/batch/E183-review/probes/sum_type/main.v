type Value = [2]int | string

fn main() {
	q := chan [2]int{cap: 3}
	q <- [1, 2]!
	q <- [3, 4]!
	v := Value(<-q)
	if v is [2]int {
		println(v[1])
	}
}
