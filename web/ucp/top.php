<?php
require 'includes/db.php';
require 'includes/init.php';
require 'includes/header.php';

if (!($player->LoggedIn())) {
    header('Location: login.php');
    die();
}

require './vendor/autoload.php';

use Phpfastcache\Helper\Psr16Adapter;
use Phpfastcache\CacheManager;


$defaultDriver = 'Sqlite';

$Psr16Adapter = new Psr16Adapter($defaultDriver);

if (!$Psr16Adapter->has('top_cache')) {
    // Setter action
    $cachedData = array(
        'hours' => $connect->query('SELECT username, hours FROM `users` WHERE top10=1 ORDER BY `hours` DESC, `minutes` DESC LIMIT 10'),
        'crimes' => $connect->query('SELECT username, arrested, crimes FROM `users` WHERE top10=1 ORDER BY `crimes` DESC, `arrested` DESC LIMIT 10'),
        'diamonds' => $connect->query('SELECT username, arrested, diamonds FROM `users` WHERE top10=1 ORDER BY `diamonds` DESC, `cookies` DESC LIMIT 10'),
        'level' => $connect->query('SELECT username, level, exp FROM `users` WHERE top10=1 ORDER BY `level` DESC, `exp` DESC LIMIT 10'),
        'mats' => $connect->query('SELECT username, materials, cash FROM `users` WHERE top10=1 ORDER BY `materials` DESC, `cash` DESC LIMIT 10'),
        'result' => $connect->query('SELECT username, bank, cash FROM `users` WHERE top10 = 1'),
        'reports' => $connect->query('SELECT username, reports FROM `users` WHERE top10=1 ORDER BY `reports` DESC LIMIT 10'),
        'newbie' => $connect->query('SELECT username, newbies FROM `users` WHERE top10=1 ORDER BY `newbies` DESC LIMIT 10'),
        'bitcoin' => $connect->query('SELECT username, bitcoin FROM `users` WHERE top10=1 ORDER BY `bitcoin` DESC LIMIT 10'),
        'ralph' => $connect->query('SELECT username, ralphrep FROM `users` WHERE top10=1 ORDER BY `ralphrep` DESC LIMIT 10')
    );
    $Psr16Adapter->set('top_cache', $cachedData, 300); // 5 minutes

} else {
    // Getter action
    $cachedData = $Psr16Adapter->get('top_cache');
}
$hoursResult = $cachedData['hours'];
$crimeResult = $cachedData['crimes'];
$diamondsResult = $cachedData['diamonds'];
$levelResult = $cachedData['level'];
$matsResult = $cachedData['mats'];
$result = $cachedData['result'];
$reportResult = $cachedData['reports'];
$newbResult = $cachedData['newbie'];
$bitcoin = $cachedData['bitcoin'];
$ralph = $cachedData['ralph'];
$wealth = array();
?>

<!-- Chartist CSS -->
<link rel="stylesheet" href="dist/plugins/chartist-js/chartist.min.css">
<link rel="stylesheet" href="dist/plugins/chartist-js/chartist-plugin-tooltip.css">
<!-- Content Wrapper. Contains page content -->
<div class="content-wrapper">
    <!-- Content Header (Page header) -->
    <div class="content-header sty-one">
        <h1>Top Statistics</h1>
        <ol class="breadcrumb">
            <li><a href="#">Home</a></li>
            <li><i class="fa fa-angle-right"></i> Top Statistics</li>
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
                    <div class="col-lg-6 m-b-3">
                        <h4 class="text-black">Highest Playtime</h4>
                        <p><code></code></p>
                        <div class="table-responsive">
                            <table class="table">
                                <thead class="bg-primary text-white">
                                    <tr>
                                        <th scope="col">#</th>
                                        <th scope="col">Username</th>
                                        <th scope="col">Hours</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <?php
                                    $place = 1;
                                    while ($row = $hoursResult->fetch(PDO::FETCH_ASSOC)) {
                                        echo '<tr><th scope="row">' . $place . '</th>';
                                        echo '<td>' . $row['username'] . '</td>';
                                        echo '<td>' . number_format($row['hours']) . '</td></tr>';
                                        $place++;
                                    } ?>
                                    </tr>
                                </tbody>
                            </table>
                        </div>
                    </div>
                    <div class="col-lg-6 m-b-3">
                        <h4 class="text-black">Top Levels</h4>
                        <p><code></code></p>
                        <div class="table-responsive">
                            <table class="table">
                                <thead class="bg-success text-white">
                                    <tr>
                                        <th scope="col">#</th>
                                        <th scope="col">Username</th>
                                        <th scope="col">Level</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <?php
                                    $place = 1;
                                    while ($row = $levelResult->fetch(PDO::FETCH_ASSOC)) {
                                        echo '<tr><th scope="row">' . $place . '</th>';
                                        echo '<td>' . $row['username'] . '</td>';
                                        echo '<td>' . $row['level'] . '</td></tr>';
                                        $place++;
                                    } ?>
                                </tbody>
                            </table>
                        </div>
                    </div>
                    <div class="col-lg-6 m-b-3">
                        <h4 class="text-black">Top Criminals</h4>
                        <p><code></code></p>
                        <div class="table-responsive">
                            <table class="table">
                                <thead class="bg-info text-white">
                                    <tr>
                                        <th scope="col">#</th>
                                        <th scope="col">Username</th>
                                        <th scope="col">Crimes</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <?php
                                    $place = 1;
                                    while ($row = $crimeResult->fetch(PDO::FETCH_ASSOC)) {
                                        echo '<tr><th scope="row">' . $place . '</th>';
                                        echo '<td>' . $row['username'] . '</td>';
                                        echo '<td>' . number_format($row['crimes']) . '</td></tr>';
                                        $place++;
                                    } ?>
                                </tbody>
                            </table>
                        </div>
                    </div>
                    <div class="col-lg-6 m-b-3">
                        <h4 class="text-black">Most Diamonds</h4>
                        <p></p>
                        <div class="table-responsive">
                            <table class="table">
                                <thead class="bg-warning text-white">
                                    <tr>
                                        <th scope="col">#</th>
                                        <th scope="col">Username</th>
                                        <th scope="col">Diamonds</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <?php
                                    $place = 1;
                                    while ($row = $diamondsResult->fetch(PDO::FETCH_ASSOC)) {
                                        echo '<tr><th scope="row">' . $place . '</th>';
                                        echo '<td>' . $row['username'] . '</td>';
                                        echo '<td>' . $row['diamonds'] . '</td></tr>';
                                        $place++;
                                    } ?>
                                </tbody>
                            </table>
                        </div>
                    </div>
                    <div class="col-lg-6 m-b-3">
                        <h4 class="text-black">Wealthiest Individuals</h4>
                        <p></p>
                        <div class="table-responsive">
                            <table class="table">
                                <thead class="bg-danger text-white">
                                    <tr>
                                        <th scope="col">#</th>
                                        <th scope="col">Username</th>
                                        <th scope="col">Money</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <?php
                                    $place = 1;
                                    while ($row = $result->fetch(PDO::FETCH_ASSOC)) {
                                        $name = $row['username'];
                                        $total = $row['bank'] + $row['cash'];
                                        $wealth[$name] =  $total;
                                    }
                                    arsort($wealth);
                                    foreach ($wealth as $x => $x_value) {
                                        if ($place > 10) {
                                            break;
                                        } else {
                                            echo '<tr><th scope="row">' . $place . '</th>';
                                            echo '<td>' . $x . '</td>';
                                            echo '<td>$' . number_format($x_value) . '</td></tr>';
                                            $place++;
                                        }
                                    }
                                    ?>
                                </tbody>
                            </table>
                        </div>
                    </div>
                    <div class="col-lg-6 m-b-3">
                        <h4 class="text-black">Most Materials</h4>
                        <p><code></code></p>
                        <div class="table-responsive">
                            <table class="table">
                                <thead class="bg-lime text-white">
                                    <tr>
                                        <th scope="col">#</th>
                                        <th scope="col">Username</th>
                                        <th scope="col">Materials</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <?php
                                    $place = 1;
                                    while ($row = $matsResult->fetch(PDO::FETCH_ASSOC)) {
                                        echo '<tr><th scope="row">' . $place . '</th>';
                                        echo '<td>' . $row['username'] . '</td>';
                                        echo '<td>' . number_format($row['materials']) . '</td></tr>';
                                        $place++;
                                    } ?>
                                </tbody>
                            </table>
                        </div>
                    </div>
                <div class="col-lg-6 m-b-3">
                    <h4 class="text-black">Most Bitcoins</h4>
                    <p><code></code></p>
                    <div class="table-responsive">
                        <table class="table">
                            <thead class="bg-lime text-white">
                                <tr>
                                    <th scope="col">#</th>
                                    <th scope="col">Username</th>
                                    <th scope="col">Bitcoins</th>
                                </tr>
                            </thead>
                            <tbody>
                                <?php
                                $place = 1;
                                while ($row = $bitcoin->fetch(PDO::FETCH_ASSOC)) {
                                    echo '<tr><th scope="row">' . $place . '</th>';
                                    echo '<td>' . $row['username'] . '</td>';
                                    echo '<td>' . number_format($row['bitcoin']) . '</td></tr>';
                                    $place++;
                                } ?>
                            </tbody>
                        </table>
                    </div>
                </div>
                <div class="col-lg-6 m-b-3">
                    <h4 class="text-black">Most Reputable in Blackmarket</h4>
                    <p><code></code></p>
                    <div class="table-responsive">
                        <table class="table">
                            <thead class="bg-lime text-white">
                                <tr>
                                    <th scope="col">#</th>
                                    <th scope="col">Username</th>
                                    <th scope="col">Reputation</th>
                                </tr>
                            </thead>
                            <tbody>
                                <?php
                                $place = 1;
                                while ($row = $ralph->fetch(PDO::FETCH_ASSOC)) {
                                    echo '<tr><th scope="row">' . $place . '</th>';
                                    echo '<td>' . $row['username'] . '</td>';
                                    echo '<td>' . number_format($row['ralphrep']) . '</td></tr>';
                                    $place++;
                                } ?>
                            </tbody>
                        </table>
                    </div>
                </div>
                </div>
                <div class="alert alert-warning" role="alert"> Staff Statistics </div>
                <div class="row">
                    <div class="col-lg-6 m-b-3">
                        <h4 class="text-black">Most Reports</h4>
                        <p><code></code></p>
                        <div class="table-responsive">
                            <table class="table">
                                <thead class="bg-purple text-white">
                                    <tr>
                                        <th scope="col">#</th>
                                        <th scope="col">Username</th>
                                        <th scope="col">Reports Accepted</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <?php
                                    $place = 1;
                                    while ($row = $reportResult->fetch(PDO::FETCH_ASSOC)) {
                                        echo '<tr><th scope="row">' . $place . '</th>';
                                        echo '<td>' . $row['username'] . '</td>';
                                        echo '<td>' . number_format($row['reports']) . '</td></tr>';
                                        $place++;
                                    } ?>
                                </tbody>
                            </table>
                        </div>
                    </div>
                    <div class="col-lg-6 m-b-3">
                        <h4 class="text-black">Most Newbie Replies</h4>
                        <p><code></code></p>
                        <div class="table-responsive">
                            <table class="table">
                                <thead class="bg-maroon text-white">
                                    <tr>
                                        <th scope="col">#</th>
                                        <th scope="col">Username</th>
                                        <th scope="col">Newbies</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <?php
                                    $place = 1;
                                    while ($row = $newbResult->fetch(PDO::FETCH_ASSOC)) {
                                        echo '<tr><th scope="row">' . $place . '</th>';
                                        echo '<td>' . $row['username'] . '</td>';
                                        echo '<td>' . number_format($row['newbies']) . '</td></tr>';
                                        $place++;
                                    } ?>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <!-- /.content -->
    <?php
    include 'includes/footer.php';
    ?>