
#mkdir myproject
echo "project created"


for i in {1..5}
do
	touch file$i.txt
done

echo "5 files created"


mkdir texts

mv *.txt texts/

echo "all text files moved"
