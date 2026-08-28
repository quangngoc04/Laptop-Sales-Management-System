-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1
-- Thời gian đã tạo: Th12 06, 2025 lúc 09:23 AM
-- Phiên bản máy phục vụ: 10.4.32-MariaDB
-- Phiên bản PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `webbanhang`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `full_name` varchar(100) DEFAULT NULL,
  `role` int(11) DEFAULT 0,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `users`
--

INSERT INTO `users` (`user_id`, `username`, `password`, `email`, `full_name`, `role`, `created_at`) VALUES
(1, 'admin', '10000:sMD+JqzL9oAlKkLAI72Gdg==:+t7YUK3wIzv46TREm6SUEIVR1qn10OUhgtJdC3n2rDA=', 'admin@myshop.vn', 'Administrator', 1, '2025-09-25 13:35:09'),
(2, 'user1', '10000:dvTwL0EmFzvlt+0/5MoDlA==:7nqH8YXM3+8+q/yMauMNLjo0REvnu2sktnni/MRnVdo=', 'user1@gmail.com', 'Nguyễn Văn A', 0, '2025-09-25 13:35:09'),
(3, 'user2', '10000:rLdmkuHPnUsx0Vkxu/WEbA==:32Z/rglMZV6PpTT4SEGndMinxDBO6l1mo2gS2n2o6dQ=', 'user2@gmail.com', 'Trần Thị B', 0, '2025-09-25 13:35:09'),
(4, 'user3', '10000:SqvpJ+2WQQdmE4JzTQ1L1Q==:HWGeRRt3TGPwlmtcyGkU9ULfUPCNfViZ6oVxrVOrutY=', 'user3@gmail.com', 'Lê Văn C', 0, '2025-09-25 14:51:58'),
(5, 'user4', '10000:3tMymAzkblzXWwjWINpNew==:Yxf76HP6f6XNMVsWS4QMEsNVEdNRJY45rysmpTCRA7E=', 'user4@gmail.com', 'Phạm Thị D', 0, '2025-09-25 14:51:58'),
(6, 'Ngoc004', '10000:bqKM0w3iLbrCt81DQ1LXKg==:gQfefARxjhM1EU496+zO1ROXMgN8qguW6msmYtQk3zk=', 'yantino2k4@gmail.com', 'Nguyễn Quang Ngọc', 0, '2025-10-10 13:53:56'),
(7, 'Thao0702', '10000:gD7I5lMHwSqfVt0BTSmAqA==:89wTr5o7YI4TqoBMEDON2NzfOjfKbP6FgdrtXvJkj4A=', 'thaodt@gmail.com', 'Đặng Thu Thảo', 0, '2025-10-11 10:16:00'),
(8, 'gin04', '10000:HOwyGosRZ7i/QY18MqEj0A==:4ghlagt14BJyUdzbVnH0aCgqTwTW0hllKVdQb+gQMvo=', 'h1234@gmail.com', 'Nguyễn Văn H', 0, '2025-10-16 15:32:47');

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
