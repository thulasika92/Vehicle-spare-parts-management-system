package ticket;


public class InvalidNameException extends Exception {
	public InvalidNameException(String message) {
        super(message);
    }
}
//throw and catch