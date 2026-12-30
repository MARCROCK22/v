struct Pipe {
	rows chan [3]int
}

fn main() {
	p := Pipe{
		rows: chan [3]int{cap: 1}
	}
	p.rows <- [1, 2, 3]!
	x := <-p.rows
	println(x[2])
}
