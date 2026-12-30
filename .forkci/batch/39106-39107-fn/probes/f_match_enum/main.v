enum Color {
	red
	green
	blue
}


const color = Color.green

fn main() {
	x := match color {
		.red { 'r' }
		.green { 'g' }
		.blue { 'b' }
	}
	println(x)
}
