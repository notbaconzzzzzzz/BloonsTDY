WaveData = [];
WaveInfo = [];
waveSelectionInd = 0;
selectedWave = -1;
groupSelectionInd = 0;
selectedGroup = -1;
verticalScroll = 0;
if (!variable_instance_exists(DataManager, "WaveData"))
{
	initializenewwave();
}
else
{
	WaveData = DataManager.WaveData;
	for (var i = 0; i < array_length(WaveData); i++)
	{
		array_push(WaveInfo, { length : 0, money : 0 });
		for (var j = 0; j < array_length(WaveData[i]); j++)
		{
			WaveData[i][j].bloonData = DataManager.BloonData[WaveData[i][j].typeIndex];
		}
		recalculatewaveinfo(i);
	}
}