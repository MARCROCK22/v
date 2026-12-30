type Row = [3]int

fn main() {
	q := chan Row{cap: 1}
	q <- Row([1, 2, 3]!)
	x := <-q
	println(x[2])
}
