const name = 'c'

fn main() {
	x := match name {
		'a' { 1 }
		'b', 'c' { 2 }
		else { 3 }
	}
	println(x)
}
