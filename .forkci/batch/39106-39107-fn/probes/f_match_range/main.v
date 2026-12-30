const size = 3

fn main() {
	x := match size {
		0...9 { 'one digit' }
		else { 'more' }
	}
	println(x)
}
