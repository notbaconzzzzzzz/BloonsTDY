if (keyboard_check(vk_control))
{
	DataManager.WaveData = WaveData;
	with (DataManager)
	{
		currentOpenFile = file_text_open_write(working_directory + "WaveData.txt");
		if (currentOpenFile != -1)
		{
			file_text_write_string(currentOpenFile, conpresswavedata(WaveData));
			file_text_close(currentOpenFile);
			currentOpenFile = -1;
		}
	}
}