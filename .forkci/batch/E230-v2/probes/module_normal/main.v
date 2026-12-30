import config

fn main() {
	own := config.Limits{
		size: 5
	}
	config.show(&own)
}
