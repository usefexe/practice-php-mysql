<?php 
$note = ['ahmed' => 14 ,'Salma'=>8,'youssef'=>17,'Meryem'=>9,'omar'=>12];
 $total =0;
 $count =0;
 $admis =0 ;
 $nonadmis =0;
foreach ($note as $key => $value) {
 $count++;
 if($value>=10){
  echo "$key : $value  -Admis" ."\n";
  $total+=$value;
   $admis ++;
 }else{
echo "$key : $value  -non valide" ."\n";
 $total+=$value;
 $nonadmis++;
 }
 
}
$maoyeene = $total/$count;
echo "===============================\n";
echo "total : $total \n";
echo "Moyenne : $maoyeene \n";
echo "Admis : $admis \n";
echo "Non Admis : $nonadmis \n";

?>