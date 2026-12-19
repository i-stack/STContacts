//
//  STContactsPermission.swift
//  STContacts
//

import Contacts

/// 通讯录授权状态。
public enum STContactsPermissionStatus: String, Sendable, CaseIterable {

    /// 尚未询问。
    case notDetermined

    /// 已授权。
    case authorized

    /// 部分授权（仅选中部分联系人）。
    case limited

    /// 临时授权。
    case provisional

    /// 用户已拒绝。
    case denied

    /// 系统限制。
    case restricted

    /// 是否已获得授权（含部分授权与临时授权）。
    public var isGranted: Bool {
        switch self {
        case .authorized, .limited, .provisional:
            return true
        case .notDetermined, .denied, .restricted:
            return false
        }
    }
}

/// 通讯录权限适配器，复用 `STContactService` 的授权实现。
@MainActor
public final class STContactsPermission {

    /// 申请前 Info.plist 中必须存在的用途描述键。
    public var requiredInfoPlistKeys: [String] { ["NSContactsUsageDescription"] }

    public init() {}

    /// 查询当前授权状态，不触发系统弹窗。
    public func status() async -> STContactsPermissionStatus {
        Self.map(STContactService.shared.permissionStatus)
    }

    /// 申请授权，返回申请后的最终状态；已决定过时系统不会重复弹窗。
    public func request() async -> STContactsPermissionStatus {
        try? await STContactService.shared.requestPermission()
        return await status()
    }

    public nonisolated static func map(_ status: STContactPermissionStatus) -> STContactsPermissionStatus {
        switch status {
        case .notDetermined: return .notDetermined
        case .authorized:    return .authorized
        case .limited:       return .limited
        case .denied:        return .denied
        case .restricted:    return .restricted
        }
    }
}
