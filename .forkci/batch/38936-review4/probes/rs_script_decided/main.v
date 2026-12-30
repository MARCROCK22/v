module main

import cfg

$if cfg.size == 5 {
	println('then')
} $else {
	println('else')
}
println('end')
