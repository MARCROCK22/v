enum Color {
	red
	green
}

type Id = int

const number = $zero(int)
const float = $zero(f64)
const text = $zero(string)
const flag = $zero(bool)
const color = $zero(Color)
const id = $zero(Id)

fn main() {
	println(number + 1)
	println(float)
	println(text.len)
	println(text + 'a')
	println(flag)
	println(color)
	println(id)
}
