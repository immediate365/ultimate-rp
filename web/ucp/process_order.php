<?php
require 'includes/db.php';
require 'includes/init.php';
require 'includes/header.php';

$stmt = $connect->prepare('SELECT dynamicadmin FROM users WHERE uid = :uid');
$stmt->execute(array(
  ':uid' => $_SESSION['ID']
));
$isDA = $stmt->fetch(PDO::FETCH_ASSOC);

if (!($player -> isAdminGreaterThan($connect, 6)) && $isDA['dynamicadmin'] == 0)
{
  die('You are not admin, IP Has been logged for Security Purposes '.$_SERVER['REMOTE_ADDR'].'');
}


try {
    $wpdb = new PDO("mysql:host=".dbhost."; dbname=wordpress", dbuser, dbpass);
    $wpdb ->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
}
catch(PDOException $e) {
    echo $e->getMessage();
}

if(isset($_GET['complete']))
{
  $sql = $wpdb->prepare("UPDATE wp_posts SET post_status = 'wc-completed' WHERE ID = ? LIMIT 1");
  $sql->execute(array($_GET['complete']));
}
else if(isset($_GET['incomplete']))
{
  $sql = $wpdb->prepare("UPDATE wp_posts SET post_status = 'wc-processing' WHERE ID = ? LIMIT 1");
  $sql->execute(array($_GET['incomplete']));
}
else{
  die('Invalid function.');
}

?>
<div class="content-wrapper"> 
    <!-- Content Header (Page header) -->
    <section class="content-header sty-one">
      <h1>Stats</h1>
      <ol class="breadcrumb">
        <li><a href="#">Home</a></li>
        <li><i class="fa fa-angle-right"></i> Donations</li>
      </ol>
    </section>
    
    <!-- Main content -->
    <div class="content">
    
    <div class="row">
        <div class="col-lg-12 m-b-3">
          <div class="box box-info">
            <div class="box-header with-border p-t-1">
              <h3 class="box-title text-black">Order Status Changed</h3>
		        <hr>
            </div>
            <!-- /.box-header -->
            <div class="box-body">
              Order #<?php echo isset($_GET['complete']) ? ($_GET['complete']) : ($_GET['incomplete']); ?> marked as <?php echo isset($_GET['complete']) ? ("Completed") : ("Processing"); ?>
            </div>
            <!-- /.box-body -->
      <!-- /.box-footer --> 
          </div>
        </div>
      </div>

    </div>
<?php 
include 'includes/footer.php';
?>