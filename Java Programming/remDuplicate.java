

public class remDuplicate
{
	public static void main(String[] args) {
		String str="programming",res="";
		for(int i=0; i<str.length(); i++) {
			char ch=str.charAt(i);
			boolean flag=false;
			for(int j=0; j<res.length(); j++) {
				if(res.charAt(j)==ch) {
					flag=true;
					break;
				}
			}
			if(!flag) {
				res+=ch;
			}
		}
		System.out.println(res);
	}
}