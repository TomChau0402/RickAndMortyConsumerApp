//
//  CharacterNotes.swift
//  RickAndMorty
//
import Foundation

enum CharacterNotes {
    static func key(_ id: Int) -> String { "rm_note_\(id)"}
    static func load(for id: Int)  -> String {
        UserDefaults.standard.string(forKey: key(id)) ?? ""
    }
    static func save(_ notes: String, for id: Int) {
        UserDefaults.standard.set(notes, forKey: key(id))
    }
}
