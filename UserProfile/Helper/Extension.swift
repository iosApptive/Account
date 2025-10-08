
extension View {
    func navItem() -> some View {
        self.frame(width: 55, height: 55)
        .background(.secondaryGray)
        .clipShape(Circle())
    }
}
