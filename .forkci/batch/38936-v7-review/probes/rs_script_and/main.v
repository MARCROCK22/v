module main

import cfg

$if cfg.flags & 2 == 2 {
	println('then')
} $else {
	println('else')
}
println('end')
