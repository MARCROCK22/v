import cfg

$if cfg.letter in [`a`, `b`] {
	fn pick() string {
		return 'then'
	}
} $else {
	fn pick() string {
		return 'else'
	}
}

fn main() {
	println(pick())
}
