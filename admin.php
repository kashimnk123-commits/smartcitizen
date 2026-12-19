<?php include 'db.php'; ?>
<!DOCTYPE html><html><head><style>
body{font-family:Arial;background:#f1f5f9;margin:0}
.header{background:#1e3a8a;color:white;padding:20px;text-align:center}
table{width:90%;margin:20px auto;background:white;border-collapse:collapse;border-radius:10px;overflow:hidden;box-shadow:0 5px 15px rgba(0,0,0,0.1)}
th{background:#2563eb;color:white;padding:12px}
td{padding:12px;text-align:center;border-bottom:1px solid #eee}
.High{background:#fee2e2;color:#dc2626;padding:5px 10px;border-radius:20px;font-weight:bold}
.Medium{background:#ffedd5;color:#ea580c;padding:5px 10px;border-radius:20px;font-weight:bold}
.Low{background:#dcfce7;color:#16a34a;padding:5px 10px;border-radius:20px;font-weight:bold}
a{display:block;text-align:center;margin:20px;color:#2563eb}
</style></head><body>
<div class="header"><h1>📊 Admin Dashboard</h1><p>Saari Complaints - Smart Citizen</p></div>
<table><tr><th>ID</th><th>Name</th><th>Complaint</th><th>Location</th><th>Priority</th><th>Status</th></tr>
<?php
$result = $conn->query("SELECT c.*, ct.name FROM Complaint c JOIN Citizen ct ON c.citizen_id=ct.citizen_id ORDER BY c.complaint_id DESC");
while($row=$result->fetch_assoc()){
  echo "<tr><td>#".$row['complaint_id']."</td><td>".$row['name']."</td><td>".$row['description']."</td><td>".$row['location']."</td><td><span class='".$row['priority']."'>".$row['priority']."</span></td><td>".$row['status']."</td></tr>";
}
?>
</table>
<a href="index.php">← Wapas Form Pe Jao</a>
</body></html>
