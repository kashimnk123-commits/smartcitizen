<?php include 'db.php'; ?>
<h2>Smart Citizen - Nayi Complaint</h2>
<form method="POST">
  Name: <input type="text" name="name" required><br><br>
  Phone: <input type="text" name="phone" required><br><br>
  Location: <input type="text" name="location" required><br><br>
  Complaint Likhein: <br>
  <textarea name="desc" required></textarea><br><br>
  <button type="submit" name="submit">Complaint Bhejo</button>
</form>

<?php
if(isset($_POST['submit'])){
  $name=$_POST['name']; $phone=$_POST['phone'];
  $loc=$_POST['location']; $desc=$_POST['desc'];
  $d = strtolower($desc);

  if(strpos($d,'pani')!==false || strpos($d,'pipe')!==false || strpos($d,'leak')!==false){
    $cat=1; $priority='High'; $pred='Water Leakage';
  } elseif(strpos($d,'light')!==false || strpos($d,'bijli')!==false){
    $cat=2; $priority='Medium'; $pred='Street Light';
  } elseif(strpos($d,'garbage')!==false || strpos($d,'kachra')!==false){
    $cat=3; $priority='Low'; $pred='Garbage';
  } else { $cat=4; $priority='Medium'; $pred='Road Damage'; }

  $conn->query("INSERT INTO Citizen (name, phone, address) VALUES ('$name','$phone','$loc')");
  $cid = $conn->insert_id;
  $conn->query("INSERT INTO Complaint (citizen_id, category_id, description, location, priority, status) VALUES ('$cid','$cat','$desc','$loc','$priority','Pending')");
  $comp_id = $conn->insert_id;
  $conn->query("INSERT INTO AIClassification (complaint_id, predicted_category, confidence) VALUES ('$comp_id','$pred', 95.00)");

  echo "<h3 style='color:green'>Ho gaya! Tumhari Complaint $pred me gayi, Priority: $priority</h3>";
}
?>
<br><a href="admin.php">Admin Dashboard Dekho</a>