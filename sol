def s(arr):
    ne=len(arr)
    ans=0
    p=0
    n=0
    d={}
    d[(0)]=-1
    for i in range(ne):
        if pr(arr[i])==True:
            p=p+1
        else:
            n=n+1
        state=(p-n)
        if state in d:
            ans=max(ans,(i-d[state]))
        else:
            d[state]=i
            
    return ans
        
def pr(n):
    if n==1:
        return False
    if n==0:
        return False
    for i in range(2,int(n**0.5)+1):
        if n%i==0:
            return False
    return True
    
arr = [2, 4, 3, 6, 5, 8]
print(s(arr))
            
