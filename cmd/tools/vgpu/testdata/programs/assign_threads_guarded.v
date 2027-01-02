fn work() {}

fn mode() string {
	return $if threads { 'threads' } $else { 'single' }
}

fn main() {
	$if threads {
		println('t')
	} $else $if windows {
		println('w')
	} $else {
		println('s')
	}
	$if !threads && macos {
		println('no')
	}
	$if threads ? {
		println('custom')
	}
	println(mode())
	$if threads {
		t := spawn work()
		t.wait()
	} $else {
		spawn work()
	}
}
