<?php
$stmt = $connect->prepare('SELECT skin, level, adminlevel, helperlevel, moderator, faction, gang, gangrank, gangleader, factionleader, regdate FROM users WHERE uid = :uid');
$stmt->execute(array(
  ':uid' => $_SESSION['ID']
));
$hData = $stmt->fetch(PDO::FETCH_ASSOC);

?>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta http-equiv="X-UA-Compatible" content="IE=edge">
<title>Ultimate Roleplay - User Control Panel 2.0</title>
<!-- Tell the browser to be responsive to screen width -->
<meta content="width=device-width, initial-scale=1, maximum-scale=1, user-scalable=no" name="viewport">

<!-- v4.0.0 -->
<link rel="stylesheet" href="dist/bootstrap/css/bootstrap.min.css">

<!-- Favicon -->
<link rel="icon" type="image/png" sizes="16x16" href="dist/img/favicon-16x16.png">

<!-- Google Font -->
<link href="https://fonts.googleapis.com/css?family=Poppins:300,400,500,600,700" rel="stylesheet">

<!-- Theme style -->
<link rel="stylesheet" href="dist/css/style.css">
<link rel="stylesheet" href="dist/css/font-awesome/css/font-awesome.min.css">
<link rel="stylesheet" href="dist/css/et-line-font/et-line-font.css">
<link rel="stylesheet" href="dist/css/themify-icons/themify-icons.css">
<link rel="stylesheet" href="dist/css/simple-lineicon/simple-line-icons.css">
<link rel="stylesheet" href="dist/plugins/datatables/css/dataTables.bootstrap.min.css">
<link rel="stylesheet" href="loader.css">


<!-- HTML5 Shim and Respond.js IE8 support of HTML5 elements and media queries -->
<!-- WARNING: Respond.js doesn't work if you view the page via file:// -->
<!--[if lt IE 9]>
  <script src="https://oss.maxcdn.com/html5shiv/3.7.3/html5shiv.min.js"></script>
  <script src="https://oss.maxcdn.com/respond/1.4.2/respond.min.js"></script>
<![endif]-->

</head>
<body class="skin-blue sidebar-mini">
<div class="wrapper boxed-wrapper">
  <header class="main-header"> 
    <!-- Logo --> 
    <a href="index.php" class="logo blue-bg"> 
    <!-- mini logo for sidebar mini 50x50 pixels --> 
    <span class="logo-mini"><img src="dist/img/logon.png" alt=""></span> 
    <!-- logo for regular state and mobile devices --> 
    <span class="logo-lg"><img src="dist/img/urp.png" style="  max-width: 100%;
  max-height: 100%;"alt=""></span> </a> 
    <!-- Header Navbar -->
    <nav class="navbar blue-bg navbar-static-top"> 
      <!-- Sidebar toggle button-->
      <ul class="nav navbar-nav pull-left">
        <li><a class="sidebar-toggle" data-toggle="push-menu" href=""></a> </li>
      </ul>
      <div class="pull-left search-box">
        <form action="#" method="get" class="search-form">
          <div class="input-group">
            <input name="search" class="form-control" placeholder="" type="text">
            <span class="input-group-btn">
            <button type="submit" name="search" id="search-btn" class="btn btn-flat"><i class="fa fa-search"></i> </button>
            </span></div>
        </form>
        <!-- search form --> </div>
      <div class="navbar-custom-menu">
        <ul class="nav navbar-nav">
          <!-- User Account  -->
          <li class="dropdown user user-menu p-ph-res"> <a href="#" class="dropdown-toggle" data-toggle="dropdown"> <img src="../images/100skin/<?php echo $hData['skin'];?>.png" class="user-image" alt="User Image"> <span class="hidden-xs"><?php echo str_replace("_", " ", $_SESSION['username']); ?></span> </a>
            <ul class="dropdown-menu">
              <li class="user-header">
                <div class="pull-left user-img"><img src="../images/100skin/<?php echo $hData['skin'];?>.png" class="img-responsive img-circle" alt="User"></div>
                <p class="text-left"><?php echo str_replace("_", " ", $_SESSION['username']); ?><small>Level <?php echo $hData['level']; ?> <br>Registered <?php echo $hData['regdate']; ?> </small> </p>
              </li>
              <li><a href="profile.php"><i class="icon-profile-male"></i> Profile</a></li>
              <li><a href="../property.php"><i class="icon-wallet"></i> My Assets</a></li>
              <li role="separator" class="divider"></li>
              <li><a href="profile.php#settings"><i class="icon-gears"></i> Account Settings</a></li>
              <li role="separator" class="divider"></li>
              <li><a href="logout.php"><i class="fa fa-power-off"></i> Logout</a></li>
            </ul>
          </li>
        </ul>
      </div>
    </nav>
  </header>
  <!-- Left side column. contains the logo and sidebar -->
  <aside class="main-sidebar"> 
    <!-- sidebar -->
    <section class="sidebar"> 
      <!-- Sidebar user panel -->
      <div class="user-panel">
        <div class="image text-center"><img src="../images/100skin/<?php echo $hData['skin'];?>.png" class="img-circle" alt="User Image"> </div>
        <div class="info">
          <p><?php echo str_replace("_", " ", $_SESSION['username']); ?></p>
          <a href="#"><i class="fa fa-circle text-success"></i> Logged In</a> </div>
      </div>
      
      <!-- sidebar menu -->
      <ul class="sidebar-menu" data-widget="tree">
        <li class="header">SERVER</li>
        <li> <a href="index.php"> <i class="fa fa-file-text"></i> <span>Dashboard</span> <span class="pull-right-container"></i> </span> </a>
        <li class="header">PLAYER</li>
        <li> <a href="stats.php"> <i class="fa fa-bar-chart-o"></i> <span>Statistics</span></a>
        <li> <a href="top.php"> <i class="fa fa-sort-amount-desc"></i> <span>Top Statistics</span> </a>
	 <li class="header">IN-CHARACTER</li>
	 <li> <a href="warrants.php"> <i class="fa fa-vcard-o"></i> <span>Warrants</span> </a>
	<?php if($hData['gangrank'] >= 5)  { ?>
	<li class="header">GANG</li>
        <li class="treeview"> <a href="#"> <i class="icon-note"></i> <span>Management</span> <span class="pull-right-container"> <i class="fa fa-angle-left pull-right"></i> </span> </a>
          <ul class="treeview-menu">
            <li><a href="#"><i class="fa fa-angle-right"></i> User Management</a></li>
            <li><a href="#"><i class="fa fa-angle-right"></i> Division Management</a></li>
            <li><a href="#""><i class="fa fa-angle-right"></i> Gang Management</a></li>
          </ul>
        </li>
	<?php } if($hData['gang'] >= 0) { ?>
        <li> <a href="#"> <i class="icon-action-redo"></i> <span>Turfs & Points</span> </a>
        <li> <a href="#"> <i class="icon-action-redo"></i> <span>View Roster</span> </a>
      	<?php } if($hData['faction'] >= 0) { ?>
        <li class="header">FACTION</li>
	<li><a href="facmotd.php"><i class="fa fa-info-circle"></i> Bulletin Board</a></li>
        <li> <a href="facroster.php"> <i class="fa fa-user-circle-o"></i> <span>View Roster</span> </a>
        <li class="treeview"> <a href="#"> <i class="fa fa-bullseye"></i> <span>CrimeStar MDC</span> <span class="pull-right-container"> <i class="fa fa-angle-left pull-right"></i> </span> </a>
          <ul class="treeview-menu">
            <li><a href="#"><i class="fa fa-angle-right"></i> Lookup</a></li>
            <li><a href="#"><i class="fa fa-angle-right"></i> BOLO Information</a></li>
            <li><a href="#""><i class="fa fa-angle-right"></i> Record & Database</a></li>
          </ul>
        </li>
	<?php } if($hData['factionleader'] >= 0 && $hData['faction'] >= 0) { ?>
	<li> <a href="#"> <i class="fa fa-briefcase"></i> <span>Management</span> </a>

	<?php } ?>
        <li class="header">STAFF</li>
        <li class="treeview"> <a href="#"> <i class="fa fa-navicon"></i> <span>Staff Roster</span> <span class="pull-right-container"> <i class="fa fa-angle-left pull-right"></i> </span> </a>
          <ul class="treeview-menu">
            <li><a href="helpers.php"><i class="fa fa-angle-right"></i> Helper</a></li>
            <li><a href="mods.php"><i class="fa fa-angle-right"></i> Moderator</a></li>
            <li><a href="admins.php"><i class="fa fa-angle-right"></i> Administrator</a></li>
	    <li><a href="formeradmins.php"><i class="fa fa-angle-right"></i>Former Admin</a></li>
          </ul>
        </li>
	<li class="header">ADMINISTRATIVE</li>
        <?php if(!isset($_SESSION['authorized']) || !$_SESSION['authorized']) { echo '<li> <a href="lockscreen.php"> <i class="icon-action-redo"></i> <span>Authorization</span> </a>'; } 
	else { 
	echo '<li> <a href="admin.php"> <i class="fa fa-bank"></i> <span>Admin BB</span> </a>';
	echo '<li> <a href="players.php"> <i class="fa fa-circle-o"></i> <span>Manage Players</span> </a>'; 
	echo '<li> <a href="thelogs.php"> <i class="fa  fa-tasks"></i> <span>View Logs</span> </a>'; 
	echo '<li> <a href="kills.php"> <i class="fa  fa-tasks"></i> <span>Lookup Kills</span> </a>'; 
	echo '<li> <a href="namehistory.php"> <i class="fa  fa-tasks"></i> <span>Find Player</span> </a>'; 
	echo '<li> <a href="bans.php"> <i class="fa fa-grav"></i> <span>Ban List</span> </a>';
	if($player -> isAdminGreaterThan($connect, 4)) { echo '<li> <a href="orders.php"> <i class="fa fa-grav"></i> <span>Orders</span> </a>'; }
	}?>
      </ul>
    </section>
    <!-- /.sidebar --> 
  </aside>