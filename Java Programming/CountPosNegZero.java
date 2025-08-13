public class CountPosNegZero
{
	public static void main(String[] args) {
		int pos=0, neg=0,zero=0;
		int[] arr={1, -3, 0, 5, -2};
		for(int i=0;i<arr.length;i++){
		    if(arr[i]>0) pos++;
		    else if(arr[i]<0) neg++;
		    else zero++;
		}
		System.out.println("POSITIVE: "+pos);
		System.out.println("NEGAITIVE: "+neg);
		System.out.println("ZERO: "+zero);
	}
}
