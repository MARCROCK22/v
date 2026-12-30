import cfg

const own = $if cfg.on { 5 } $else { 6 }

$if own & 4 == 4 && cfg.Num is int {
	println('then')
} $else {
	println('else')
}
println('end')
