module omitted_config_mod

@[params]
pub struct Config {
pub:
	size int = first_size()
}

fn first_size() int {
	return 3
}

pub fn draw(config Config) int {
	return config.size
}

pub struct Pen {}

pub fn (p Pen) draw(config Config) int {
	return config.size
}
