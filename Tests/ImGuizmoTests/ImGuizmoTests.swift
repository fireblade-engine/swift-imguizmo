import ImGui
import ImGuizmo
import Testing

@Suite("ImGuizmo Tests")
struct ImGuizmoTests {
    @Test("ImGuizmo enablement state")
    func testEnablement() {
        ImGuizmo_Enable(true)
        #expect(!ImGuizmo_IsUsing())
    }

    @Test("ImGuizmo operations enum presence")
    func testOperations() {
        let translateOp = TRANSLATE
        #expect(translateOp.rawValue != 0)
    }
}
