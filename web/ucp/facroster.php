<?php
require 'includes/db.php';
require 'includes/init.php';
require 'includes/header.php';

if($hData['faction'] < 0)
{
	echo '<p>This feature is restricted for faction members.</p>';
	die();
}
$stmt = $connect->prepare('SELECT username, factionrank, lastlogin FROM users WHERE faction = :facid ORDER BY factionrank DESC');
$stmt->execute(array(
  ':facid' => $hData['faction']
  ));
?>

<!-- Chartist CSS -->
<link rel="stylesheet" href="dist/plugins/chartist-js/chartist.min.css">
<link rel="stylesheet" href="dist/plugins/chartist-js/chartist-plugin-tooltip.css">
  <!-- Content Wrapper. Contains page content -->
  <div class="content-wrapper"> 
    <!-- Content Header (Page header) -->
    <div class="content-header sty-one">
      <h1>Faction Roster</h1>
      <ol class="breadcrumb">
        <li><a href="#">Home</a></li>
        <li><i class="fa fa-angle-right"></i> Faction <i class="fa fa-angle-right"></i> Faction Roster</li>
      </ol>
    </div>
    
    <!-- Main content -->
    <div class="content">
      <div class="card">
      <div class="card-body">
        <div class="row">
            <h4 class="text-black">Faction Roster</h4>
            <p><code></code></p>
            <div class="table-responsive">
              <table class="table">
                <thead class="bg-red text-white">
                  <tr>
                    <th scope="col">#</th>
                    <th scope="col">Username</th>
                    <th scope="col">Rank</th>
                    <th scope="col">Last active</th>
                  </tr>
                </thead>
                <tbody>
                   <?php
                    $place = 1;
                    while($row = $stmt -> fetch(PDO::FETCH_ASSOC)) 
                    {
	                    echo '<tr><th scope="row">'. $place .'</th>';
	                    echo '<td>'. $row['username'] .'</td>';
	                    echo '<td>'. $row['factionrank'] .'</td>';
	                    echo '<td>'. $row['lastlogin'] .'</td></tr>';
	                    $place++;	
                    }?>
                  </tr>
                </tbody>
              </table>
            </div>
        	</div>
         </div>
      </div>
    </div>
    <!-- /.content --> 
<?php
include 'includes/footer.php';
?>