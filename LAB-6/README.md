# LAB-6 — Build a Network-Driven Directory

## API Endpoint

**Base URL:** `https://jsonplaceholder.typicode.com`
**Endpoint:** `GET /users`
**Full URL:** `https://jsonplaceholder.typicode.com/users`

JSONPlaceholder is a free, classroom-approved fake REST API for testing and prototyping. The `/users` endpoint returns a JSON array of 10 user objects, each containing name, username, email, phone, website, address (with geo coordinates), and company details.

## Project Structure

| File | Purpose |
|------|---------|
| `User.swift` | Codable model types matching the JSON response (User, Address, Geo, Company) |
| `UserService.swift` | Networking layer using URLSession with async/await, URLComponents, and URLRequest |
| `UserViewModel.swift` | ObservableObject that drives the UI with loading/error states |
| `DirectoryApp.swift` | App entry point |
| `UserListView.swift` | Scrollable list of users with pull-to-refresh |
| `UserDetailView.swift` | Detail view showing contact, address, and company info |

## Tasks Covered

1. **API Selection** — JSONPlaceholder `/users` endpoint (documented above)
2. **Codable Models** — `User`, `Address`, `Geo`, `Company` structs conforming to `Codable` and `Identifiable`
3. **URLSession + async/await** — `UserService.fetchUsers()` builds the request with `URLComponents` and `URLRequest`, awaits `URLSession.shared.data(for:)`
4. **JSONDecoder + List/Detail** — Response decoded with `JSONDecoder`; `UserListView` displays all users, tapping a row navigates to `UserDetailView`

## Sample JSON Response

```json
[
  {
    "id": 1,
    "name": "Leanne Graham",
    "username": "Bret",
    "email": "Sincere@april.biz",
    "address": {
      "street": "Kulas Light",
      "suite": "Apt. 556",
      "city": "Gwenborough",
      "zipcode": "92998-3874",
      "geo": { "lat": "-37.3159", "lng": "81.1496" }
    },
    "phone": "1-770-736-8031 x56442",
    "website": "hildegard.org",
    "company": {
      "name": "Romaguera-Crona",
      "catchPhrase": "Multi-layered client-server neural-net",
      "bs": "harness real-time e-markets"
    }
  }
]
```
