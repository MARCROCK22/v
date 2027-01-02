type Tag = string

fn (t Tag) str() string {
	return '#' + string(t)
}

type RawTag = string

fn (t RawTag) str() string {
	return string(t)
}

type Ids = []int

fn (i Ids) str() string {
	return 'Ids(${i.len}:${i[0]})'
}

type Dict = map[string]string

fn (d Dict) str() string {
	return 'Dict(${d.len}:${d['k']})'
}

struct Holder[T] {
	value T
}

fn (h Holder[T]) get() T {
	return h.value
}

fn same[T](x T) T {
	return x
}

fn run_check() {
	t := Tag('alpha_'.repeat(6))
	rt := RawTag('beta_'.repeat(6))
	ids := Ids([10, 20, 30])
	d := Dict({
		'k': 'val_'.repeat(6)
	})
	h := Holder[Tag]{Tag('gamma_'.repeat(6))}
	hr := Holder[RawTag]{RawTag('delta_'.repeat(6))}
	println(same(t))
	println(same(rt))
	println(same(ids))
	println(same(d))
	println(h.get())
	println(hr.get())
	mut churn := []string{}
	for _ in 0 .. 40 {
		churn << 'Z'.repeat(64)
	}
	println(t)
	println(rt)
	println(ids)
	println(d)
	println(h.value)
	println(hr.value)
	println(churn.len)
}

fn main() {
	run_check()
}
