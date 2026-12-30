$for param in exists.params {
	println(param.name)
}
$for attr in getwd.attributes {
	println(attr.name)
}
println(exists('main.vsh'))
