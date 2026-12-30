module main

import cfg

$if cfg.level == 4 {
	println('then')
} $else {
	println('else')
}
println('end')
