import shape

$if shape.size == 5 {
	println('five')
}
$if path_separator == '/' {
	println('sep')
}
$if os.path_separator == '/' {
	println('os sep')
}
