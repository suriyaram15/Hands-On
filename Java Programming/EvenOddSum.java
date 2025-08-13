public class EvenOddSum
{
	public static void main(String[] args) {
		int eve=0, odd=0;
		int[] arr={2, 5, 7, 8};
		for(int i=0;i<arr.length;i++){
		    if(arr[i]%2==0) eve+=arr[i];
		    else odd+=arr[i];
		}
		System.out.println("EVEN SUM: "+eve);
		System.out.println("ODD SUM: "+odd);
	}
}
