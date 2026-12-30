import config

fn read(l &config.Limits) int {
	return l.size
}

fn main() {
	println(read(&config.limits))
}
