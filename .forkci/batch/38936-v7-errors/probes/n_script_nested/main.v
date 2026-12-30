import cfg

$if cfg.Num is int && cfg.size == 5 {
	$if cfg.Num is string && cfg.size == 5 {
		println('wrong inner')
	} $else {
		println('inner')
	}
} $else $if cfg.size == 6 {
	println('wrong else if')
}
println('end')
