fn yes() bool {
	return true
}



const x = if yes() { ['a', 'b'] } else { ['c'] }

fn main() {
	println(x)
}
