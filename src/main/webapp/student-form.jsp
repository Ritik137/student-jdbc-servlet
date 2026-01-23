<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>Student Form</title></head>
<body>

<h2>Student Registration</h2>

<form action="student/create" method="post">
  ID: <input type="number" name="id" required><br><br>
  Name: <input type="text" name="name" required><br><br>
  Email: <input type="email" name="email" required><br><br>
  Password: <input type="password" name="password" required><br><br>
  Phone: <input type="text" name="phone"><br><br>
  Address: <input type="text" name="address"><br><br>
  DOB: <input type="text" name="dob" placeholder="YYYY-MM-DD"><br><br>

  <button type="submit">Submit</button>
</form>

</body>
</html>
