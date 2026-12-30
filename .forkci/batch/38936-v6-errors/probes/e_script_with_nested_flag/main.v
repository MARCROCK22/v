import cfg

$if cfg.Num is string && cfg.size == 5 {
	$if linux {
		#flag -la_library_that_does_not_exist
	}
}
println('end')
