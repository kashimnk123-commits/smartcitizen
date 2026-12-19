<?php include 'db.php'; ?>
<!DOCTYPE html><html><head><style>
body{font-family:Arial;background:#f1f5f9;margin:0}
.header{background:#065f46;color:white;padding:20px;text-align:center}
.card{width:90%;margin:20px auto;background:white;padding:20px;border-radius:12px;box-shadow:0 5px 15px rgba(0,0,0,0.1);display:flex;justify-content:space-between;align-items:center}
.info b{font-size:18px}
select{padding:8px;border-radius:8px;border:1px solid #ccc}
button{background:#059669;color:white;border:none;padding:9px 18px;border-radius:8px;cursor:pointer;font-weight:bold}
button:hover{background:#047857}
.High{background:#fee2e2;color:#dc2626;padding:5px 10px;border-radius:20px;font-weight:bold;font-size:13px}
.Medium{background:#ffedd5;color:#ea580c;padding:5px 10px;border-radius:20px;font-weight:bold;font-size:13px}
.Low{background:#dcfce7;color:#16a34a;padding:5px 10px;border-radius:20px;font-weight:bold;font-size:13px}
a{display:block;text-align:center;margin:20px;color:#059669}
</style></head><body>
<div class="header"><h1>👷 Officer Dashboard</h1><p>Complaints Update Karo - Smart Citizen</p></div>
<?php
if(isset($_POST['update'])){
  $conn->query("UPDATE Complaint SET status='".$_POST['status']."' WHERE complaint_id=".$_POST['id']);
  echo "<p style='text-align:center;color:green'><b>✅ Status Update Ho Gaya!</b></p>";
}
$result = $conn->query("SELECT c.*, ct.name FROM Complaint c JOIN Citizen ct ON c.citizen_id=ct.citizen_id ORDER BY c.complaint_id DESC");
while($row=$result->fetch_assoc()){
  echo "<div class='card'><div class='info'><b>#".$row['complaint_id']." - ".$row['description']."</b><br>".$row['name']." | ".$row['location']." | <span class='".$row['priority']."'>".$row['priority']."</span> | Abhi: ".$row['status']."</div>
  <form method='POST'><input type='hidden' name='id' value='".$row['complaint_id']."'>
  <select name='status'><option>Pending</option><option>In Progress</option><option>Resolved</option></select>
  <button name='update'>Update</button></form></div>";
}
?>
<a href="index.php">← Wapas Form Pe Jao</a>
</body></html>