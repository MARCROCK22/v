module re

const cache = [1, 2, 3]

@[params]
pub struct Opt {
pub:
	c []int = cache
	n int   = cache.len
	d []int = cache.clone()
}

pub fn f(o Opt) string { return '${o.c} ${o.n} ${o.d}' }

pub fn g[T](x T) string { return '${x} ${cache.clone()} ${cache.contains(2)} ${cache}' }
