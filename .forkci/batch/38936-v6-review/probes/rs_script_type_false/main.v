module main

import cfg

$if cfg.Num is string && cfg.size == 5 {
	println('then')
} $else {
	println('else')
}
println('end')
