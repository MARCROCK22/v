enum Color {
	red = 3
	blue
}

type Row = [2]Color

fn main() {
	q := chan Row{cap: 1}
	q <- Row([Color.blue, .red]!)
	x := <-q
	println(x[0])
	r := chan [2]?int{cap: 1}
	r <- [?int(1), none]!
	y := <-r
	println(y[0] or { 0 })
	println(y[1] or { 7 })
	p := chan [2]&int{cap: 1}
	n := 5
	p <- [&n, &n]!
	z := <-p
	println(*z[1])
}
