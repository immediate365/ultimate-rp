<?php
require 'includes/db.php';
require 'includes/init.php';
require 'includes/header.php';

if (!($player->LoggedIn())) {
  header('Location: login.php');
  die();
}

$adminData = $connect->query('SELECT username, adminlevel, adminname, reports, hours, lastlogin FROM `users` WHERE adminlevel > 0 ORDER BY `adminlevel` DESC');

function returnType($id)
{
  if ($id == 1)
    return "Trial Administrator";
  else if ($id == 2)
    return "Junior Administrator";
  else if ($id == 3)
    return "General Administrator";
  else if ($id == 4)
    return "Senior Administrator";
  else if ($id == 5)
    return "Head Administrator";
  else if ($id == 6)
    return "General Manager";
  else if ($id == 7)
    return "Assistant Management";
  else if ($id == 8)
    return "Management";
}
?>

<!-- Chartist CSS -->
<link rel="stylesheet" href="dist/plugins/chartist-js/chartist.min.css">
<link rel="stylesheet" href="dist/plugins/chartist-js/chartist-plugin-tooltip.css">
<!-- Content Wrapper. Contains page content -->
<div class="content-wrapper">
  <!-- Content Header (Page header) -->
  <div class="content-header sty-one">
    <h1>Staff Roster</h1>
    <ol class="breadcrumb">
      <li><a href="#">Home</a></li>
      <li><i class="fa fa-angle-right"></i> Staff Roster</li>
    </ol>
  </div>

  <!-- Main content -->
  <div class="content">
    <div class="alert alert-dark alert-dismissible fade show" role="alert"> Data is cached and may not be up to date.
      <button type="button" class="close" data-dismiss="alert" aria-label="Close"> <span aria-hidden="true">x</span> </button>
    </div>
    <div class="card">
      <div class="card-body">
        <div class="row">
          <h4 class="text-black">Admin Team Roster</h4>
          <p><code></code></p>
          <div class="table-responsive">
            <table class="table">
              <thead class="bg-red text-white">
                <tr>
                  <th scope="col">#</th>
                  <th scope="col">Username</th>
                  <th scope="col">Reports</th>
                  <th scope="col">Hours</th>
                  <th scope="col">Level</th>
                  <th scope="col">Last active</th>
                </tr>
              </thead>
              <tbody>
                <?php
                $place = 1;
                while ($row = $adminData->fetch(PDO::FETCH_ASSOC)) {
                  if ($row['adminlevel'] == 1 && !($player->isAdminGreaterThan($connect, 1))) {
                    continue;
                  }
                  echo '<tr><th scope="row">' . $place . '</th>';
                  echo '<td>' . $row['username'] . ' (' . $row['adminname'] . ')</td>';
                  echo '<td>' . $row['reports'] . '</td>';
                  echo '<td>' . $row['hours'] . '</td>';
                  echo '<td>' . returnType($row['adminlevel']) . '</td>';
                  echo '<td>' . $row['lastlogin'] . '</td></tr>';
                  $place++;
                } ?>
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