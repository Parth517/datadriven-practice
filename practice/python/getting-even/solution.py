def extract_odd_numbers(s):
  return [int(x) for x in s.split() if int(x)%2]
