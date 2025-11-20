echo  "satrting automation task"

mkdir -p ~/demo

echo "directory demo created"
mkdir -p ~/demo/logs ~/demo/files

echo "subfolders 'logs' and files created"

touch ~/demo/files/file1.txt

touch ~/demo/files/file2.txt

echo "sample files created"

echo "this is the log entry file" >~/demo/files/file1.txt

echo "Error :something went wrong!"  >~/demo/files/file2.txt

echo "added contyent to files"

mv ~/demo/files/*.txt ~/demo/logs/

echo "files moved to logs folder"




