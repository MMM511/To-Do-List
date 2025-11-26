//
//  AddTaskViewController.swift
//  To-Do List
//
//  Created by Hamada Mahmoud on 25/11/2025.
//

import UIKit
import CoreData

class AddTaskViewController: UIViewController, UITextViewDelegate {
    
    @IBOutlet weak var titleTextField: UITextField!
    @IBOutlet weak var noteTextView: UITextView!
    
    private let placeholderLabel = UILabel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Add Task"
        noteTextView.delegate = self
        setupPlaceholder()
        
        noteTextView.layer.cornerRadius = 8
        noteTextView.layer.borderWidth = 1
        noteTextView.layer.borderColor = UIColor.gray.cgColor
        
    }
    
    func setupPlaceholder() {
        placeholderLabel.text = "Add a note..."
        placeholderLabel.textColor = UIColor.lightGray
        placeholderLabel.font = noteTextView.font
        placeholderLabel.textAlignment = .natural
        placeholderLabel.isHidden = !noteTextView.text.isEmpty
        
        noteTextView.addSubview(placeholderLabel)
        placeholderLabel.frame = CGRect(x: 5, y: 8, width: noteTextView.frame.width - 10, height: 20)
        
    }
    
    func textViewDidChange(_ textView: UITextView) {
        placeholderLabel.isHidden = !textView.text.isEmpty
    }
    @IBAction func didTapSaveTask(_ sender: Any) {
        guard let title = titleTextField.text, !title.isEmpty, let note = noteTextView.text, !note.isEmpty else { return }
        
        let persistentContainer = NSPersistentContainer(name: "Model")
        persistentContainer.loadPersistentStores { _ , error in
            if let error {
                print("ERROR: \(error.localizedDescription)")
            }
            let viewContext = persistentContainer.viewContext
            let task = Task(context: viewContext)
            task.title = title
            task.note = note
            do {
                try viewContext.save()
                print("Save Data ✅")
            } catch {
                print("ERROR-2: \(error.localizedDescription)")
            }
        }
    }
}
