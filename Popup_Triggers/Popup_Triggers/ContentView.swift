//
//  ContentView.swift
//  Popup_Triggers
//
//  Created by Sanny on 2026/1/15.
//
/*
 1. 淡进淡出
 2. 关闭 popup：点击按钮，拖拽到高/宽仅剩一半，点击 popup 外层
 */

import SwiftUI

struct ContentView: View {
    @State private var showPopover = false
    @State private var width: CGFloat = 0 // 父容器的宽度
    @State private var height: CGFloat = 0 // 父容器的高度
    @GestureState private var popupOffset: CGSize = .zero
    @GestureState private var textOffset: CGSize = .zero
    
    var body: some View {
        ZStack {
            VStack {
                Text("Three Triggers")
                
                Spacer()
                
                Button("Show Popup") {
                    showPopover.toggle()
                }
                .buttonStyle(.borderedProminent)
            }
            .font(.largeTitle)
            .blur(radius: showPopover ? 1 : 0) // 展示 pop 时，模糊化底层视图
            .animation(.easeInOut(duration: 2), value: showPopover)
            
            ZStack {
                Color.white
                    .opacity(0.1) // 用 Color.clear 点击无效
                    .ignoresSafeArea()
                    .onTapGesture {
                        showPopover.toggle()
                    }
                
                VStack {
                    Text("Drag half of the popup off the screen")
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(.yellow)
                    
                    Spacer()
                    
                    Text("Tap outside of the popup to close")
                    
                    Spacer()
                    
                    Button("Tap This Button to Close") { // 按钮关闭
                        showPopover.toggle()
                    }
                }
                .frame(height: 300)
                .border(.gray.opacity(0.5))
                .clipShape(RoundedRectangle(cornerRadius: 20))
                .padding()
            }
            .offset(popupOffset) // 拖动手势导致的移动
            .opacity(showPopover ? 1 : 0)
            .gesture(
                DragGesture()
                    .updating($popupOffset, body: { value, popupOffset, transaction in
                        popupOffset = value.translation
                    })
                    .onEnded({ value in // 上下左右移动出一半的距离，就关闭popup
                        let movedHeight = value.translation.height
                        let movedWidth = value.translation.width
                        
                        if movedHeight > height/2 || movedHeight < -height/2
                            || movedWidth > width/2 || movedWidth < -width/2
                        {
                            showPopover.toggle()
                        }
                    })
            )
            .animation(.easeInOut(duration: 2), value: showPopover)
        }
        .onGeometryChange(for: CGSize.self, of: { proxy in
            proxy.size
        }, action: { newValue in
            self.height = newValue.height // 获得父容器的高度
            self.width = newValue.width // 获得父容器的宽度
        })

    }
}

#Preview {
    ContentView()
}
