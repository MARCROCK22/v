module main

const size = 5
const doubled = size * 2
const level = u8(5)
const on = true

fn main() {
	name := $if level == 4 { 'four' } $else { 'else' }
	println(name)
	println($if doubled == 10 { 1 } $else { 2 })
}
