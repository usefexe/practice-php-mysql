<?php
 
 $product = 'laptop';
 $price=4566;
 $quntity=2;
 $total=$price/$quntity;
 $reuction = 0;
 if($total>=5000){
  $reuction=10;
  $total*1.1;
 }elseif($total>=2000){
   $total*1.05;
   $reuction=5;
 }
 
 echo '====== FACTURE ======' . PHP_EOL;
 echo 'Produit  : '. $product . PHP_EOL;
 echo 'Quantité : '.$quntity. PHP_EOL;
 echo 'prix Unite :'.$price. PHP_EOL;
 echo  PHP_EOL;
 echo 'total:' . $total. PHP_EOL;
 echo 'reduction' . $reuction. PHP_EOL;


 ?>