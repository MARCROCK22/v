fn count() int {
	return 4
}

$if !js {
	count := 'text'
	println(count.len)
}
println(count)
