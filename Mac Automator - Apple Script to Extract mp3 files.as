on run droppedFiles
	-- If nothing dropped, quit gracefully
	if (count of droppedFiles) = 0 then return
	
	-- Take the first dropped file only
	set f to item 1 of droppedFiles
	set inputFile to POSIX path of f
	
	set fileName to do shell script "basename " & quoted form of inputFile & " | sed 's/\\.[^.]*$//'"
	set parentDir to do shell script "dirname " & quoted form of inputFile
	set outputFile to parentDir & "/" & fileName & ".mp3"
	
	-- ffmpeg command (change to .wav if needed)
	set cmd to "/opt/homebrew/bin/ffmpeg -y -i " & quoted form of inputFile & " -vn -ar 44100 -ac 2 -b:a 192k " & quoted form of outputFile
	
	try
		do shell script cmd
		display dialog "✅ Extracted: " & outputFile buttons {"OK"} default button 1
	on error errMsg
		display dialog "❌ Error: " & errMsg buttons {"OK"} default button 1
	end try
end run
