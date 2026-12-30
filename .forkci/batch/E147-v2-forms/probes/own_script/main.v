module main

const size = 5
const doubled = size * 2
const level = u8(5)
const on = true

$if level == 5 {
	println('then')
} $else {
	println('else')
}
$if doubled == 11 {
	println('wrong')
}
println('end')
