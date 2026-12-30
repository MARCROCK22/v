module cache

pub fn clear(name string) int { return name.len }
pub fn clone() int { return 7 }
pub fn first() int { return 8 }
pub fn index(n int) int { return n + 100 }
pub fn contains(n int) string { return 'c${n}' }
pub fn str() string { return 'mod str' }
pub fn delete(n int) int { return n * 2 }
pub fn keys() []string { return ['k'] }
pub fn wait() int { return 11 }
pub fn map(n int) int { return n + 1 }
pub fn pop() int { return 12 }
