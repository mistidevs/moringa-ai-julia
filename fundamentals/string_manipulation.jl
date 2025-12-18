sq = number * number
s = string(sq)
total_len = max(length(s), mid_size*2)
s = lpad(s, total_len, '0') # pad left with zeros
start = div(length(s) - mid_size, 2) + 1
mid_digits = s[start:start+mid_size-1]
number = parse(Int, mid_digits)