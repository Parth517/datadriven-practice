def find_max(nums: list[int]) -> int:
  maximum=nums[0]
  for i in nums:
    if i>maximum:
      maximum=i
  return maximum
