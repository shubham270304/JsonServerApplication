.pragma library

function getCompanies(callback) {
    var request = new XMLHttpRequest()

    request.open("GET", "http://localhost:3000/companies")

    request.onreadystatechange = function() {
        if (request.readyState === XMLHttpRequest.DONE) {

            var data = JSON.parse(request.responseText)

            callback(data)
        }
    }

    request.send()
}

function addCompany(name, logo, products, callback) {
    var request = new XMLHttpRequest()

    request.open("POST", "http://localhost:3000/companies")

    request.setRequestHeader("Content-Type", "application/json")

    var productList = products.split(",")
    var formattedProducts = ""

    for (var index = 0; index < productList.length; index++) {
        formattedProducts += (index + 1) + ". " + productList[index].trim()

        if (index < productList.length - 1) {
            formattedProducts += "\n"
        }
    }

    var company = {
        name: name,
        logo: logo,
        products: formattedProducts
    }

    request.onreadystatechange = function() {
        if (request.readyState === XMLHttpRequest.DONE) {
            callback()
        }
    }

    request.send(JSON.stringify(company))
}

function deleteCompany(id, callback) {
    var request = new XMLHttpRequest()

    request.open(
        "DELETE",
        "http://localhost:3000/companies/" + id
    )

    request.onreadystatechange = function() {
        if (request.readyState === XMLHttpRequest.DONE) {
            callback()
        }
    }

    request.send()
}

function updateCompanyProducts(id, products, callback) {
    var request = new XMLHttpRequest()

    request.open(
        "PATCH",
        "http://localhost:3000/companies/" + id
    )

    request.setRequestHeader("Content-Type", "application/json")

    var company = {
        products: products
    }

    request.onreadystatechange = function() {
        if (request.readyState === XMLHttpRequest.DONE) {
            callback()
        }
    }

    request.send(JSON.stringify(company))
}