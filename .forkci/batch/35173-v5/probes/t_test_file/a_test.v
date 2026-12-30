module main

struct Hold {
	cb fn () string = fn () string { return show(4) }
}

fn test_a() {
	assert Hold{}.cb() == 'show 4'
}
