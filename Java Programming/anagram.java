
public class anagram
{
	public static void main(String[] args) {
		String str1="listen";
		String str2="silent";
		int[] count=new int[256];
		int flag=0;
		if(str1==null||str2==null) System.out.print("false");
		else if(str1.length()!=str2.length()) System.out.print("false");
		else {
			for(int i=0; i<str1.length(); i++) {
				count[str1.charAt(i)]++;
				count[str2.charAt(i)]--;
				for(int j:count) {
					if(j!=0) flag=0;
				}
				flag=1;
			}
		}
		if(flag==1) {
			System.out.print("True");
		}

	}
}