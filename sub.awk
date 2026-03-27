{
	split($0, arr); 
	len = length(arr);
	delete arr[1];
  	for ( a = 1 ; a <= len ; a++ ) printf("%s ", arr[a])
	printf("\n")
}

