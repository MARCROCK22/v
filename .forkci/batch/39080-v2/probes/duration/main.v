import time

@[assert_continues]
fn check() {
	d := time.Duration(2 * time.second)
	assert d == time.second
	assert [d] == [time.minute]
	assert d.milliseconds() == 1
	assert d < 1500 * time.millisecond
}

fn main() {
	check()
	println('done')
}
