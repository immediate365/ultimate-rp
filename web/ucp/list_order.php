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

if(isset($_GET['search']))
{
    $sql = $wpdb->prepare("SELECT
    p.ID AS 'Order ID',
    p.post_date AS 'Purchase Date',
    MAX( CASE WHEN pm.meta_key = '_billing_ingame'   AND p.ID = pm.post_id THEN pm.meta_value END ) AS 'Ingame',
      CASE p.post_status
        WHEN 'wc-pending'    THEN 'Pending Payment'
        WHEN 'wc-processing' THEN 'Processing'
        WHEN 'wc-on-hold'    THEN 'On Hold'
        WHEN 'wc-completed'  THEN 'Completed'
        WHEN 'wc-cancelled'  THEN 'Cancelled'
        WHEN 'wc-refunded'   THEN 'Refunded'
        WHEN 'wc-failed'     THEN 'Failed'
      ELSE 'Unknown'
      END AS 'Purchase Status',
    MAX( CASE WHEN pm.meta_key = '_order_total'         AND p.ID = pm.post_id THEN pm.meta_value END ) AS 'Order Total',
    MAX( CASE WHEN pm.meta_key = '_paid_date'           AND p.ID = pm.post_id THEN pm.meta_value END ) AS 'Paid Date',
    ( select group_concat( order_item_name separator '</p>' ) FROM wp_woocommerce_order_items where order_id = p.ID ) AS 'Items Ordered'
  FROM  wp_posts AS p
  JOIN  wp_postmeta AS pm ON p.ID = pm.post_id
  JOIN  wp_woocommerce_order_items AS oi ON p.ID = oi.order_id
  WHERE post_type = 'shop_order' AND p.ID = ?
  GROUP BY p.ID
  ORDER BY post_date DESC");
  $sql->execute(array($_GET['search']));
}
else
{
  $sql = $wpdb->prepare("SELECT
    p.ID AS 'Order ID',
    p.post_date AS 'Purchase Date',
    MAX( CASE WHEN pm.meta_key = '_billing_ingame'   AND p.ID = pm.post_id THEN pm.meta_value END ) AS 'Ingame',
      CASE p.post_status
        WHEN 'wc-pending'    THEN 'Pending Payment'
        WHEN 'wc-processing' THEN 'Processing'
        WHEN 'wc-on-hold'    THEN 'On Hold'
        WHEN 'wc-completed'  THEN 'Completed'
        WHEN 'wc-cancelled'  THEN 'Cancelled'
        WHEN 'wc-refunded'   THEN 'Refunded'
        WHEN 'wc-failed'     THEN 'Failed'
      ELSE 'Unknown'
      END AS 'Purchase Status',
    MAX( CASE WHEN pm.meta_key = '_order_total'         AND p.ID = pm.post_id THEN pm.meta_value END ) AS 'Order Total',
    MAX( CASE WHEN pm.meta_key = '_paid_date'           AND p.ID = pm.post_id THEN pm.meta_value END ) AS 'Paid Date',
    ( select group_concat( order_item_name separator '</p>' ) FROM wp_woocommerce_order_items where order_id = p.ID ) AS 'Items Ordered'
  FROM  wp_posts AS p
  JOIN  wp_postmeta AS pm ON p.ID = pm.post_id
  JOIN  wp_woocommerce_order_items AS oi ON p.ID = oi.order_id
  WHERE post_type = 'shop_order'
  GROUP BY p.ID
  ORDER BY post_date DESC");
  $sql->execute();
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
              <h3 class="box-title text-black">Latest Orders</h3>
		<p>
		<hr>
		<b><u>Index of status</u></b><br>
		<span class='label label-success'>Completed</span></td> | Order paid, marked as complete from ACP<br>
		<span class='label label-info'>Processing</span></td> | Order paid, but not processed.<br>
		<span class='label label-warning'>Pending</span> | Order created, no payment occured.<br>
		<span class='label label-danger'>Cancelled</span> | Order cancelled, no payment occured.<br>
		</p>
            </div>
            <!-- /.box-header -->
            <div class="box-body">
              <div class="table-responsive">
                <table class="table no-margin">
                  <thead>
                    <tr>
                      <th>Order ID</th>
                      <th>Character Name</th>
                      <th>Order Info</th>
                      <th>Status</th>
                      <th>Total</th>
                      <th>Paydate</th>
                    </tr>
                  </thead>
                  <tbody>
                    <?php
                    foreach ($sql->fetchAll() as $row) {
                        echo "<tr>";
                            echo "<td>".$row['Order ID']."</td>";
                            echo "<td>".$row['Ingame']."</td>";
                            echo "<td>".$row['Items Ordered']."</td>";
                            switch($row['Purchase Status'])
                            {
                                case "Processing":
                                {
                                    echo "<td><span class='label label-info'>".$row['Purchase Status']."</span></td>";
					$status = $row['Purchase Status'];

                                    break;
                                }
                                case "Completed":
                                {
                                    echo "<td><span class='label label-success'>".$row['Purchase Status']."</span></td>";
					$status = $row['Purchase Status'];

                                    break;
                                }
                                case "Cancelled":
                                {
                                    echo "<td><span class='label label-danger'>".$row['Purchase Status']."</span></td>";
                                    break;
                                }
                                default:
                                {
                                    echo "<td><span class='label label-warning'>".$row['Purchase Status']."</span></td>";
                                }
                            }
                            echo "<td>$".number_format($row['Order Total'], 2)."</td>";
                            echo "<td>".$row['Paid Date']."</td>";
                        echo "</tr>";                    }
                    ?>
                  </tbody>
                </table>
		<?php if(isset($_GET['search']) && isset($status)) 
		{
			echo '<div class="box-header with-border">
			<h3 class="box-title">Process Order (abuse = ban)</h3>
			</div>
			<center><form action="process_order.php" method="get">
				<input type="hidden" name="complete" value="'. $_GET['search'] .'" />
				<button type="submit" class="btn btn-success">Mark as processed</button>
			</form>
			<hr>
			<form action="process_order.php" method="get">
				<input type="hidden" name="incomplete" value="'. $_GET['search'] .'" />
				<button type="submit" class="btn btn-info">Mark as processing</button>
			</form></center><hr>';			
		}?> 

              </div>
              <!-- /.table-responsive -->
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