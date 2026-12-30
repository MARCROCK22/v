import quick

struct Counts {}

fn (mut c Counts) generate(mut rng quick.Rng) map[string]int {
	return {
		'a': rng.next_int_range(0, 1000)
	}
}

fn (mut c Counts) render(v map[string]int) string {
	return v.str()
}

fn main() {
	mut counts := Counts{}
	report := quick.check_report[map[string]int](mut counts, fn (v map[string]int) bool {
		return v['a'] < 500
	})
	failure := report.failure or { panic('no failure') }
	println(failure.value)
	println(failure.rendered)
	println(failure.shrinks > 0)
}
