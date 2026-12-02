


function jsonTableToHtml(json) {
    const table = document.createElement("table")
    const headerRow = document.createElement("tr")

    for (let key in json) {
        const tableHeaderCell = document.createElement("th")
        tableHeaderCell.textContent = key
        headerRow.append(tableHeaderCell)
    }

    table.append(headerRow)

    // Just get the length of the first JSON list
    const rowAmount = json[Object.keys(json)[0]].length

    // For each row, create the cell from each column at the row index
    for (let i = 0; i < rowAmount; i++) {
        const row = document.createElement("tr")
        for (let key in json) {
            const dataCell = document.createElement("td")
            dataCell.textContent = json[key][i]
            row.append(dataCell)
        }
        table.append(row)
    }

    return table
}

function parseHtml(text) {
    return new DOMParser().parseFromString(text, "text/html").body.firstElementChild
}

async function handleTable(response) {
    const contentType = response.headers.get("Content-Type")

    if (contentType === "application/json") {
        return jsonTableToHtml(await response.json())
        // graphContent.replaceChildren(jsonTableToHtml(await response.json()))
    }
    else if (contentType === "text/html") {
        return parseHtml(await response.text())
    }
}


const showComments = document.querySelector("#show-comments")
const byDifficulty = document.querySelector("#choose-lang-by-difficulty")
const byPopularity = document.querySelector("#choose-lang-by-popularity")
const graphContent = document.querySelector("#graph-content")

showComments.addEventListener("click", async () => {
    const response = await fetch("/timeline/1/")
    graphContent.replaceChildren(parseHtml(await response.text()))
})

byDifficulty.addEventListener("click", async () => {
    const response = await fetch("/langs_difficulty")
    graphContent.replaceChildren(await handleTable(response))
})

byPopularity.addEventListener("click", async () => {
    let response = await fetch("/langs_popularity")
    graphContent.replaceChildren(await handleTable(response))
})


// Sidebar handling
const menuButton = document.querySelector("#menu-button")
const nonTop = document.querySelector("#sidebar-non-top")
const sidebarSurface = document.querySelector("#sidebar-surface")

let menuOpen = false

function closeMenu() {
    menuOpen = false
    nonTop.classList.add("hide-left")
    sidebarSurface.classList.add("hide-left")
}

function openMenu() {
    menuOpen = true
    nonTop.classList.remove("hide-left")
    sidebarSurface.classList.remove("hide-left")
}

function toggleMenuOpen() {
    if (menuOpen) {
        closeMenu()
    } else {
        openMenu()
    }
}

menuButton.addEventListener("click", toggleMenuOpen)