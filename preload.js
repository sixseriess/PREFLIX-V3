const { contextBridge, shell } = require("electron");

contextBridge.exposeInMainWorld("preflix", {
  openExternal: async (value) => {
    try {
      const url = new URL(value);
      if (!["https:", "http:"].includes(url.protocol)) return false;
      await shell.openExternal(url.href);
      return true;
    } catch {
      return false;
    }
  }
});
