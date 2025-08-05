<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Rigister Page</title>
</head>
<body style="background-image: url('https://th.bing.com/th/id/R.4b985f3033a328f7b4a0a4b4b45b68f7?rik=YIv3bJ%2fdCcPTGQ&riu=http%3a%2f%2fwallpapercave.com%2fwp%2fQJ0trsu.jpg&ehk=cWf%2f4f6A8jJ1IabgBUIjSY55fIhZxce3VjKknTua5Lk%3d&risl=&pid=ImgRaw&r=0">
   <marquee behavior="alternate">
<h1 style="font-size: 50px;color: DARKBLUE;align-content: center;"> WELCOME TO REGISTER PAGE</h1>
    </marquee>
    <div align="center">

<form action="register"method="post" style="font-size: 45px;"><br>
    <table border="1px" style="background-image: url('https://th.bing.com/th/id/R.4b985f3033a328f7b4a0a4b4b45b68f7?rik=YIv3bJ%2fdCcPTGQ&riu=http%3a%2f%2fwallpapercave.com%2fwp%2fQJ0trsu.jpg&ehk=cWf%2f4f6A8jJ1IabgBUIjSY55fIhZxce3VjKknTua5Lk%3d&risl=&pid=ImgRaw&r=0');color: darkblue;">
    
    <tr>
    <td>
    <label>FistName :</label>
    </td>
    <td>
    <input type="text" name="fistName" placeholder="Enter Fist Name Here" required>
    </td>
    </tr>
    <tr>
    <td>
    <label>Last Name :</label>
    </td>
    <td>
    <input type="text" name="lastName" placeholder="Enter Last Name Here" required>
    </td>
    </tr>
    
    <tr>
    <td>
    <label>Date of Birth :
    </label>
    </td>

    <td>
    <input type="date" name="birthDate" max="2010-01-01" required>
    </td>
    </tr>
    
    <tr>
    <td>
    <label>SELECT GENDER :</label>
    </td>
    <td>
    <input type="radio" name="gender" value="Male">Male
    <input type="radio" name="gender" value="Female">Female
    <input type="radio" name="gender" value="custom">Custom
    </td>
    </tr>
    
    <tr>
    <td>
    <label>Select District	</label>
    </td>
    <td>
    <select type="district" name="district">
    <option value="Pune">Pune</option>
    <option value="Sangli">Sangli</option>
    <option value="Nashik">Nashik</option>
    <option value="Mumbai">Mumbai</option>
    <option value="Satara">Satara</option>
    
    
    
    </select>
    </td>
    </tr>
    
    <tr>
    <td>
    <label>Email Id :</label>
    </td>
    <td>
    <input type="email" name="emailId" placeholder="Enter Email Id Here"
    pattern="[a-z0-9._%+\-]+@[a-z0-9.\-]+\.[a-z]{2,}$" title="Invalid Email Id" required>
    </td>
    </tr>
    
    <tr>
    <td>
    <label>Password</label>
    </td>
    <td>
    <input type="password" name="password" placeholder="Enter Password Here"
    pattern="(?=.*\d)(?=.*[a-z])(?=.*[A-Z]).{8,}"
    title="Must contain at least one number and one uppercase and lowercase letter,and at least 8 or more characters">
    </td>
    </tr>
    
    <tr>
    <td>
    <label>Mobile No :</label>
    </td>
    <td>
    <input type="tel" name="mobileNo" placeholder="Enter Mobile No Here" patter="[7-9]{1}[0-9{9]" title="Invalid Mobile No" required>
    </td>
    </tr>
    
    <tr>
    <td>
    <label>Address</label>
    </td>
    <td>
    <textarea rows="3" cols="30" name="address" required></textarea>
    </td>
    </tr>
    
    </table>
    <input style="background-color: DARKBLUE;color:white;" type="reset">
    <input style="background-color: DARKBLUE;COLOR:WHITE;" type="submit"onclick="Rigester">
   </form>
    </div>

</body>
</html>