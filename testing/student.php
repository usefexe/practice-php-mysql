<?php 
$note = ['ahmed' => 14 ,'Salma'=>8,'youssef'=>17,'Meryem'=>9,'omar'=>12];
function GetStatus($note){
   if($note>=10){
   return 'admis';
   }else{
      return 'non admis ';
   }
}

 $total =0;
 $count =0;
 $admis =0 ;
 $nonadmis =0;
foreach ($note as $key => $value) {
 $adm= GetStatus($value);

 $count++;
   $total+=$value;
  echo "$key : $value  -$adm" ."\n";
  
   $adm==='admis'?$admis++:$nonadmis++;
}

$maoyeene = $total/$count;
echo "===============================\n";
echo "total : $total \n";
echo "Moyenne : $maoyeene \n";
echo "Admis : $admis \n";
echo "Non Admis : $nonadmis \n";


?>