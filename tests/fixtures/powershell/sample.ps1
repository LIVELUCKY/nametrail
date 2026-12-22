enum Status {
    Unknown
}

class BookStore : BaseStore {
    [string] $Name

    [void] Refresh([int] $id) {
        Get-Book -Id $id
    }
}

function Get-Book {
    param([int] $Id)
    Invoke-RestMethod "/api/v1/books"
}
