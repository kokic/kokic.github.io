#html.script("\n" + ```js
  const date = new Date(document.lastModified);
  document.addEventListener("DOMContentLoaded", () => {
    document.getElementById("last-updated").textContent = date.toDateString()
  })
```.text + "\n")
