<?php
require 'includes/db.php';
require 'includes/init.php';
require 'includes/header.php';

if(!($player -> LoggedIn()))
{
	header('Location: login.php');
	die();
}
if($hData['faction'] < 0)
{
	echo '<p>This feature is restricted for faction members.</p>';
	die();
}
$stmt = $connect->prepare('SELECT motd FROM factions WHERE id = :facid');
$stmt->execute(array(
  ':facid' => $hData['faction']
  ));

$facMotd = $stmt->fetch(PDO::FETCH_ASSOC);
?>
<div class="content-wrapper"> 
    <!-- Content Header (Page header) -->
    <div class="content-header sty-one">
      <h1>Server Log List</h1>
      <ol class="breadcrumb">
        <li><a href="#">Home</a></li>
        <li><i class="fa fa-angle-right"></i> Faction <i class="fa fa-angle-right"></i> Bulletin Board</li>
      </ol>
    </div>
    
    <!-- Main content -->
    <div class="content">
      <div class="card">
      	<div class="card-body">
        	<h4 class="text-black m-t-3">Faction Message of the Day</h4>
		<hr>
        	<p><?php echo implode ($facMotd); ?></p>
		</div>
	</div>
<!-- /.content --> 
</div>
<!-- /.content-wrapper -->

<?php
include 'includes/footer.php';
?>