
struct AccountRow: View {
    let item:Account
    var body: some View {
        HStack {
            Image(item.imageName)
                .resizable()
                .scaledToFill()
                .frame(width: 40, height: 40)
                .clipShape(Circle())
                .padding(.trailing)
            Text(item.title)
        }
        .padding(.horizontal)
    }
}
