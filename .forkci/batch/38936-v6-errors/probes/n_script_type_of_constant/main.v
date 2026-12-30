import cfg

$if cfg.level is u8 && cfg.flags & 4 == 4 {
	println('then')
} $else {
	println('else')
}
println('end')
