import config

fn grow(mut l config.Limits) {
	l.size++
}

fn fill(mut s []int) {
	s[0] = 9
}

fn change[T](x T) {
	mut l := &config.limits
	l.size = 3
	println(x)
}

fn main() {
	mut own := config.Limits{
		sides: [1]
	}
	grow(mut own)
	fill(mut own.sides)
	change(1)
	println(config.limits.size)
}
