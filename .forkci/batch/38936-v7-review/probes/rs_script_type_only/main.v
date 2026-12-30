module main

import cfg

$if cfg.Num is int {
	println('then')
} $else {
	println('else')
}
println('end')
