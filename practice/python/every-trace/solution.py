def index_of_all(readings, target):
  lst = []
  i = 0
  for num in readings:
    if num == target:
      lst.append(i)
      i += 1
      continue
    i += 1
  return lst
