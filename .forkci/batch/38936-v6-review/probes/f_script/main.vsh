import cfg

$if cfg.size == 5 {
	x := 1
	println('five ${x}')
} $else {
	println('other')
}
$if cfg.off {
	println('off')
}
