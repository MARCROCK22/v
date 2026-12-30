const size = 3

const x = match size {
	0...9 { 'one digit' }
	else { 'more' }
}

fn main() {
	println(x)
}
