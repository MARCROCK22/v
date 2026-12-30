const size = 3

fn main() {
	x := (match size {
		3 { 1 }
		else { 2 }
	})
	println(x)
}
