enum Color {
	red
	green
	blue
}


const color = Color.green

const x = match color {
	.red { 'r' }
	.green { 'g' }
	.blue { 'b' }
}

fn main() {
	println(x)
}
