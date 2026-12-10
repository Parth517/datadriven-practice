def extract_odd_numbers(s):
  lst = s.split()
  lst = list(map(int, lst))
  ans=[]
  for num in lst:
    if num%2==0:
      continue
    ans.append(num)



  return ans
