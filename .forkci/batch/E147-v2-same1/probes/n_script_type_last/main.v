import cfg

$if cfg.size == 5 && cfg.Num is int {
	println('then')
} $else {
	println('else')
}
println('end')
