module main



const my_size = 5
const my_on = true
const my_name = 'x'
const my_minus = -5

fn main() {
	x := 1
	s := $if my_size == 6 { x } $else { 5 }
	println(s)
}
