module main

import cfg

$if cfg.Num is int && cfg.size == 5 {
	println('then')
} $else {
	println('else')
}
println('end')
