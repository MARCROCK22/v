module main

import cfg

$if cfg.missing == 3 {
	println('then')
} $else {
	println('else')
}
println('end')
