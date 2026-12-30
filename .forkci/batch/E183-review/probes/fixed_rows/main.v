fn main() {
	q := chan [2]int{cap: 3}
	q <- [1, 2]!
	q <- [3, 4]!
	rows := [<-q, <-q]!
	println(rows[1][0])
}
