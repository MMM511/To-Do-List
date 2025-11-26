//
//  TasksListTableViewCell.swift
//  To-Do List
//
//  Created by Hamada Mahmoud on 25/11/2025.
//

import UIKit

class TasksListTableViewCell: UITableViewCell {
    
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var notesLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        containerView.layer.cornerRadius = 10
        containerView.layer.masksToBounds = true
        
    }
    
    func configureCell(with task: Task) {
        titleLabel.text = task.title
        notesLabel.text = task.note
    }
    
}
