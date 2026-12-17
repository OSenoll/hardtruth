chrome.alarms?.create('nap', { periodInMinutes: 15 });
chrome.alarms?.onAlarm.addListener(async () => {
  const tabs = await chrome.tabs.query({ active: false, discarded: false });
  for (const t of tabs) chrome.tabs.discard(t.id);
});
