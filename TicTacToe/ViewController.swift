//
//  ViewController.swift
//  TicTacToe
//
//  Created by Адлет Жумагалиев on 05.10.2025.
//

import UIKit

class ViewController: UIViewController {
    
    var player = 1
    var board = [0, 0, 0, 0, 0, 0, 0, 0, 0]
    var winArray = [[0, 1, 2], [3, 4, 5], [6, 7, 8], [0, 3, 6], [1, 4, 7], [2, 5, 8], [0, 4, 8], [2, 4, 6]]

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }

    @IBAction func game(_ sender: UIButton) {
        print(sender.tag)
        
        if board[sender.tag - 1] != 0 {
            return
        }
        
        board[sender.tag - 1] = player
        
        if player == 1 {
            sender.setBackgroundImage(UIImage(named: "cross"), for: .normal)
            player = 2
        } else {
            sender.setBackgroundImage(UIImage(named: "circle"), for: .normal)
            player = 1
        }
        
        for win in winArray {
            if board[win[0]] == board[win[1]] && board[win[1]] == board[win[2]] && board[win[2]] == 1 {
                print("X win")
                
                let alert = UIAlertController(title: "X win", message: "X win", preferredStyle: .alert)
                
                alert.addAction(UIAlertAction(title: "Ok", style: .default, handler: { UIAlertAction in
                    self.clearBoard()
                }))
                
                present(alert, animated: true)
            } else if board[win[0]] == board[win[1]] && board[win[1]] == board[win[2]] && board[win[2]] == 2 {
                print("O win")
                
                let alert = UIAlertController(title: "O win", message: "O win", preferredStyle: .alert)
                
                alert.addAction(UIAlertAction(title: "Ok", style: .default, handler: { UIAlertAction in
                    self.clearBoard()
                }))
                
                present(alert, animated: true)
            } else if board.contains(0) == false {
                print("It's a draw")
                
                let alert = UIAlertController(title: "It's a draw", message: "It's a draw", preferredStyle: .alert)
                
                alert.addAction(UIAlertAction(title: "Ok", style: .default, handler: { UIAlertAction in
                    self.clearBoard()
                }))
                
                present(alert, animated: true)
            }
                
        }
    }
    
    func clearBoard() {
        for i in 0..<9 {
            let button = view.viewWithTag(i + 1) as! UIButton
            button.setBackgroundImage(nil, for: .normal)
            
            board[i] = 0
        }
        player = 1
    }
    
}

