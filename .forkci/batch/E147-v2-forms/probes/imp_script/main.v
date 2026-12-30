module main

import cfg

$if cfg.level == 5 {
	println('then')
} $else {
	println('else')
}
$if cfg.doubled == 11 {
	println('wrong')
}
println('end')
