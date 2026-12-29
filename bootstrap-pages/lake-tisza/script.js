const sightList = document.querySelector("#sight-list");
const sightImage = document.querySelector("#sight-image");
const sightText = document.querySelector("#sight-text");

function showSight(button) {
  const id = button.dataset.sight;

  sightImage.src = `${id}.jpg`;
  sightImage.alt = button.textContent;
}
