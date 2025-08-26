package ticket;


public class user {
	
	private int ID;
	private String Name;
	private String Email;
	private String Subject;
	private String Message;
	

	
	public user(int ID, String Name, String Email, String Subject, String Message) {
		super();
		this.ID = ID;
		this.Name = Name;
		this.Email = Email;
		this.Subject = Subject;
		this.Message = Message;
	}
	
	public user(String Name, String Email, String Subject, String Message) {
		super();
		this.Name = Name;
		this.Email = Email;
		this.Subject = Subject;
		this.Message = Message;
	}

	public int getID() {
		return ID;
	}
	public void setID(int ID) {
		this.ID = ID;
	}
	public String getName() {
		return Name;
	}
	public void setName(String Name) {
		this.Name = Name;
	}
	public String getEmail() {
		return Email;
	}
	public void setEmail(String Email) {
		this.Email = Email;
	}
	public String getSubject() {
		return Subject;
	}
	public void setSubject(String Subject) {
		this.Subject = Subject;
	}
	public String getMessage() {
		return Message;
	}
	public void setMessage(String Message) {
		this.Message = Message;
	}
	
	
}