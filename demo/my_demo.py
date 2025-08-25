

nums.sort()
print(nums)
res = []

for i in range(1, len(nums) - 2):

	left = 0
	right = len(nums) - 1
	while (left < i and right > i):
		while (left < i and right > i and nums[left] + nums[right] + nums[i] < 0) :
			left += 1
		while (left < i and right > i and nums[left] + nums[right] + nums[i] > 0) :
			right -= 1

		if (left< i and right > i and nums[left] + nums[right] + nums[i] == 0):
			res.append([nums[left], nums[i], nums[right]])
			while(nums[left] == nums[left+1]):
				left +=1
			while(nums[right] == nums[right-1]):
				right = right-1
			left +=1
			right -= 1
return res