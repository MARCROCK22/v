const size = 3

fn main() {
	x := match size {
		3 { 'three' }
		else { 'other' }
	}
	println(x)
}
