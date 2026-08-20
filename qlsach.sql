-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1
-- Thời gian đã tạo: Th8 20, 2026 lúc 03:01 PM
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
-- Cơ sở dữ liệu: `qlsach`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nguoidung`
--

CREATE TABLE `nguoidung` (
  `TenDangNhap` varchar(50) NOT NULL,
  `MatKhau` varchar(50) NOT NULL,
  `HoTen` varchar(100) DEFAULT NULL,
  `Email` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `nguoidung`
--

INSERT INTO `nguoidung` (`TenDangNhap`, `MatKhau`, `HoTen`, `Email`) VALUES
('Diem', '12345', 'Nguyễn Thị Diễm', 'khongbietgihetkk@gmail.com');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `sach`
--

CREATE TABLE `sach` (
  `Id` int(11) NOT NULL,
  `TenSach` varchar(50) NOT NULL,
  `TacGia` varchar(50) NOT NULL,
  `Gia` double NOT NULL,
  `SoLuong` int(11) NOT NULL,
  `Hinh` varchar(30) NOT NULL,
  `TomTat` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `sach`
--

INSERT INTO `sach` (`Id`, `TenSach`, `TacGia`, `Gia`, `SoLuong`, `Hinh`, `TomTat`) VALUES
(1, 'Harry Potter và hòn đá phù thủy', 'J. K. Rowling', 190000, 7, 'HarryPotterHDPT.png', '\"Harry Potter Và Hòn Đá Phù Thủy\" được chuyển thể từ tiểu thuyết cùng tên năm 1997 của nhà văn J.K. Rowling. Phim kể về Harry Potter, một cậu bé 11 tuổi mồ côi cha mẹ sống cùng gia đình dì dượng Dursley. Trong ngày sinh nhật thứ 11, Harry phát hiện ra mình là một phù thủy nổi tiếng và được mời đến trường Hogwarts để học phép thuật. Tại ngôi trường phù thủy kỳ diệu này, Harry gặp những người bạn thân thiết và khám phá ra bí mật về Hòn đá Phù thủy - vật thể có thể tạo ra sự bất tử.'),
(2, 'Harry Potter và Chiếc cốc lửa', 'J. K. Rowling', 190000, 4, 'HarryPotterCCL.png', '\"Harry Potter Và Chiếc Cốc Lửa\" (Harry Potter and the Goblet of Fire) theo chân Harry Potter (Daniel Radcliffe) trong năm học thứ tư tại trường Hogwarts khi cuộc thi Tam Pháp Thuật được tổ chức giữa ba trường pháp thuật uy danh. Chiếc Cốc Lửa bí ẩn lựa chọn Harry Potter một cách bất ngờ làm đại diện thứ tư, dù cậu chưa đủ tuổi tham gia. Harry phải đối mặt với ba thử thách đầy nguy hiểm và bí ẩn. Bộ phim được chuyển thể từ tiểu thuyết cùng tên của tác giả J.K. Rowling, mang đến những khung cảnh phép thuật hoành tráng và câu chuyện đầy cảm xúc về tình bạn, sự trưởng thành của các nhân vật chính.'),
(3, 'Bé Mùa Xuân và Tóc Tiên', 'Ngọc Nga', 120000, 5, 'BeMuaXuan.png', 'Ngày nảy ngày nay… Có một bé tiên đẹp xinh và bận rộn sẵn sàng kết bạn với một cô bé xấu xí, cô độc. Tình bạn đến một cách tự nhiên nhờ những trái tim hồn nhiên, và nó trở nên kì diệu nhờ sự hi sinh lớn lao của những con người bé bỏng.\r\n\r\nVà ngày nảy ngày nay còn có một cô bé “mọt sách”  có thể xua tan các đám mây xám xịt đang bao phủ ngôi làng của mình. Phép lạ đến từ sự khát khao nhìn thấy cầu vồng, từ những chăm chút, kiên trì… và  bằng tất cả tình yêu thơ trẻ.\r\n\r\nCổ tích là bất tận trong thế giới tuổi thơ. Trên trang sách ngày nảy ngày nay, cổ tích là đời thường được pha trộn giữa hư và thực. Mỗi hình ảnh, mỗi câu chuyện đều đẹp thần kì qua giọng kể hấp dẫn của tác giả Ngọc Nga và nét vẽ  bay bổng của họa sĩ Tooru.'),
(4, 'Harry Potter và Phòng Chứa Bí Mật', 'J. K. Rowling', 190000, 4, 'HarryPotterPCBM.png', 'Câu chuyện bắt đầu khi Harry Potter bước vào năm học thứ hai tại Hogwarts. Phòng chứa bí mật huyền thoại được mở ra sau 50 năm, đe dọa tính mạng các học sinh có dòng máu tạp chủng. Những thông điệp đáng sợ xuất hiện trên tường hành lang, cảnh báo về sự trở lại của người thừa kế Slytherin.\r\n\r\nCác học sinh bị hóa đá một cách bí ẩn, tạo nên không khí căng thẳng trong toàn trường. Harry bắt đầu nghe thấy những giọng nói kỳ lạ mà người khác không thể nghe được. Cùng với Ron và Hermione, cậu phải đối mặt với những bí ẩn về quá khứ của Hogwarts và khám phá sự thật đằng sau căn phòng bí mật. Chuyển thể từ tiểu thuyết cùng tên của tác giả J.K. Rowling, phim mang đến những tình tiết gay cấn với sự xuất hiện của Tom Riddle trẻ tuổi và con rắn khổng lồ Basilisk.'),
(5, 'Lâu đài của Howls', 'Diana Wynne Jones', 150000, 4, 'Laudai.png', 'Miyazaki Hayao Sophie, một cô gái 18 tuổi, sinh ra và lớn lên tại một thị trấn nhỏ nằm bên rìa vùng hoang địa, nơi cô quản lý cửa hàng mũ của người cha quá cố. Một ngày nọ, cô tình cờ gặp một chàng trai đẹp trai bí ẩn trên phố, người đã mời cô cùng dạo chơi trên bầu trời, mang đến một trải nghiệm kỳ diệu khiến trái tim Sophie rung động. Nhưng đêm hôm đó, Sophie bị mụ phù thủy vùng hoang địa nguyền rủa, biến cô thành một bà lão 90 tuổi. Không chấp nhận số phận, Sophie rời nhà để tìm kiếm cách hóa giải lời nguyền. Cuối cùng, cô tìm đến lâu đài di động của pháp sư Howl, nơi cô trở thành người giúp việc cho anh ấy.'),
(6, 'Truyện Kiều', 'Nguyễn Du', 190000, 6, 'TruyenKieu.png', '“Truyện Kiều” là một tác phẩm văn học lớn và kinh điển của văn học Việt Nam, được viết bởi nhà thơ Nguyễn Du vào đầu thế kỷ 19. Cuốn sách được xem như một kiệt tác văn học của dân tộc, thể hiện tinh thần nhân đạo, cách mạng và tư tưởng đạo đức sâu sắc.\r\n\r\nTác phẩm tập trung vào câu chuyện của Kiều, một cô gái trẻ xinh đẹp, mạnh mẽ và thông minh. Kiều đã trải qua nhiều gian nan và thử thách trong cuộc sống để bảo vệ tình yêu, gia đình và danh dự. Cuốn sách không chỉ là một câu chuyện tình lãng mạn, mà còn chứa đựng nhiều triết lý nhân văn, làng văn và đạo đức về sự kiên định, hy vọng và ý chí.\r\n\r\n“Truyện Kiều” được biết đến với cách diễn đạt uyển chuyển, sử dụng ngôn ngữ ca dao trữ tình phản ánh đời sống văn hóa, xã hội Việt Nam thời đó. Tác phẩm này đã để lại ấn tượng sâu sắc trong lòng độc giả và trở thành một biểu tượng của văn học Việt Nam.\r\n\r\nThông qua câu chuyện về Kiều, Nguyễn Du đã vẽ nên một bức tranh đầy màu sắc về tình yêu, hy sinh, khổ đau và tình người, làm cho người đọc suy tư và cảm xúc về ý nghĩa sâu xa của cuộc sống và con người.'),
(7, 'Chúa tể của những chiếc nhẫn', 'J.R.R. Tolkien', 80000, 4, 'Chuate.png', 'Tác phẩm “Chúa Tể của Những Chiếc Nhẫn” (The Lord of the Rings) của J.R.R. Tolkien là một trong những tác phẩm tiểu thuyết sử thi giả tưởng nổi tiếng nhất thế giới, được viết dưới dạng ba cuốn sách: “Hiệp Hội Nhẫn” (The Fellowship of the Ring), “Hai Tòa Tháp” (The Two Towers), và “Sự Trở Về của Nhà Vua” (The Return of the King). Dưới đây là bản tóm tắt chi tiết hơn về ba phần của tác phẩm:\r\n\r\nHiệp Hội Nhẫn\r\n\r\nCâu chuyện bắt đầu ở Shire, nơi sinh sống yên bình của các Hobbit, với lễ mừng sinh nhật thứ 111 của Bilbo Baggins. Bilbo bí mật rời bỏ Shire, để lại cho cháu mình, Frodo Baggins, một chiếc nhẫn kỳ lạ cùng với ngôi nhà và tất cả tài sản của mình. Gandalf, một pháp sư mạnh mẽ và là bạn lâu năm của Bilbo, sau đó tiết lộ với Frodo rằng chiếc nhẫn là Chiếc Nhẫn Tối Thượng, mang sức mạnh để kiểm soát tất cả các chiếc Nhẫn Quyền Năng khác và là công cụ của Sauron, Chúa tể bóng tối, để trỗi dậy và thống trị Trung Địa. Để ngăn chặn điều này, chiếc nhẫn phải bị hủy diệt tại Núi Doom ở Mordor, nơi nó được chế tạo.\r\n\r\nFrodo, cùng với các bạn Hobbit của mình – Sam, Merry, và Pippin – lên đường trong một cuộc phiêu lưu đầy nguy hiểm. Họ được gia nhập bởi Gandalf, Aragorn (còn được biết đến với cái tên Strider, một Dúnedain của Bắc vương quốc và người thừa kế ngai vàng Gondor), Legolas (một Elf từ rừng Mirkwood), Gimli (một Dwarf từ dãy núi Lonely), và Boromir (con trai của Người Điều Hành của Gondor). Hiệp hội Nhẫn được thành lập với mục đích hỗ trợ Frodo trên hành trình đến Mordor.\r\n\r\nHai Tòa Tháp\r\n\r\nSau cái chết của Gandalf trong cuộc chiến với Balrog ở Moria và sự tan rã của Hiệp hội tại sông Anduin, câu chuyện tách thành hai nhánh chính. Frodo và Sam, với sự “hướng dẫn” của Gollum, một sinh vật bí ẩn từng là chủ nhân của chiếc nhẫn, tiếp tục hành trình đến Mordor. Gollum, bị ám ảnh bởi Nhẫn Tối Thượng và có ý định giành lại nó, dẫn họ vào rừng Fangorn và sau đó là vào thành phố nhện Shelob’s Lair.\r\n\r\nTrong khi đó, Aragorn, Legolas, và Gimli theo dấu Uruk-hai, những chiến binh được lai tạo bởi Saruman, người đã phản bội, để giải cứu Merry và Pippin. Họ gặp lại Gandalf, giờ đây là Gandalf the White, đã được tái sinh với sức mạnh lớn hơn. Merry và Pippin kết bạn với Ent, những sinh vật giống cây khổng lồ, và thuyết phục họ chiến đấu chống lại Saruman. Cuộc chiến tại Helm’s Deep và việc Ent tấn công Isengard đánh dấu sự sụp đổ của Saruman.\r\n\r\nSự Trở Về của Nhà Vua\r\n\r\nFrodo và Sam vật lộn để tiếp tục hành trình trong khi phải chịu sự phản bội của Gollum và sự chia rẽ giữa họ do sức mạnh ngày càng tăng của Chiếc Nhẫn. Trong khi đó, Gandalf, Aragorn, Legolas, và Gimli hợp lực với Gondor và các lực lượng khác của Trung Địa để đối đầu với quân đội khổng lồ của Sauron trong Trận chiến của Pelennor Fields.\r\n\r\nAragorn sử dụng Palantír để thách thức Sauron và thu hút sự chú ý của ông ta, giảm bớt áp lực đối với Frodo và Sam. Aragorn cũng dẫn dắt Quân đoàn của Dead, những linh hồn bị nguyền rủa đã giúp đánh bại lực lượng của Sauron tại Pelennor. Frodo và Sam, sau khi vượt qua nhiều khó khăn, cuối cùng cũng đến được Núi Doom, nơi Frodo, dưới ảnh hưởng của Nhẫn, từ chối phá hủy nó. Chính sự can thiệp cuối cùng của Gollum, trong nỗ lực giành lại chiếc nhẫn, đã vô tình dẫn đến việc phá hủy nó, khiến Sauron bị tiêu diệt và giải phóng Trung Địa.\r\n\r\nCuộc chiến kết thúc, Aragorn trở thành vua của Gondor và kết hôn với Arwen, con gái của Elrond. Hobbits trở về Shire, phát hiện ra rằng nó đã bị Saruman chiếm đóng (dưới cái tên Sharkey) và họ phải giành lại quê hương của mình. Sách kết thúc với sự rời đi của Frodo, Bilbo, Gandalf, và Elf đến Undying Lands, để lại Sam, Merry, và Pippin tại Shire.\r\n\r\n“Tác phẩm “Chúa Tể của Những Chiếc Nhẫn” không chỉ là một câu chuyện phiêu lưu hấp dẫn mà còn chứa đựng nhiều tầng nghĩa sâu xa về lòng dũng cảm, tình bạn, sự hy sinh và cuộc chiến giữa thiện và ác.'),
(8, 'NobiTa và ba chàng hiệp sĩ mộng mơ', 'Fujiko Fujio', 30000, 4, 'Nobita.jpg', 'Câu truyện được bắt đầu bằng giấc mơ làm hiệp sĩ của Nôbita và cũng chính vì mải mơ mộng nên sáng hôm sau cậu đã bị muộn học. Và rồi vào 1 buổi sáng sớm tới trường Nôbita nhớ ra là cậu chưa làm bài tập nên đã chạy lên ngọn núi sau trường để hoàn thành nốt nhưng Nôbita không thể nào làm được. Rồi 1 ông lão xuất hiện với bộ mặt giống 1 con vẹt, ông ta cho Nôbita ăn trái trí tuệ để cậu có thể làm xong được bài tập của mình. Sau khi ăn xong Nôbita đã nhanh chóng làm xong bài tập, cậu quay lại cảm ơn ông lão nhưng rồi cậu chợt nhận ra mình đang nằm mơ.... Nhưng kì lạ ở chỗ giấc mơ đã thành sự thật, Nôbita đã làm xong hết bài tập và được thầy giáo tuyên dương trước lớp. Chiều hôm đó cô bạn Xuka muốn nhờ Nôbita giảng hộ bài tập trên lớp, Nôbita vui vẻ nhận lời nhưng khi cầm quyển sách cậu chợt nhận ra rằng hình như cậu đã hết thông minh. Trên đường trở về Nôbita lại gặp ông lão và hỏi xin trái trí tuệ và rồi được ông lão nói rằng chỉ có đến thế giới của \"Ba chàng hiệp sĩ mộng mơ\" mới có trái trí tuệ cho cậu... Nôbita băn khoăn không biết thế giới đó ở đâu thì khi về nhà lại nghe thấy Đôrêmon nhắc tới. Thì ra đó là 1 cuộn băng trong thế giới giấc mơ...\r\n\r\nNôbita bước vào cuộc phiêu lưu với thân phận là người hầu cho hiệp sĩ Xêkôkô và sau đó nhờ may mắn đã qua mặt được Chaienen và Xêkôkô để trở thành hiệp sĩ Mũ bạc. Rồi cậu gặp Xukan - thực ra là công chúa XuXuka giả trai trốn ra khỏi hoàng cung. Nhóm bạn tiếp tục phiêu lưu tới khe núi rồng, tại đây Nôbita đã cắt được râu rồng nhưng cậu lại không muốn giết nó. Để đền ơn, con rồng đã cho Đôđôrêmon - Xukan - Nônôbita xuống tắm suối nước nóng có pha mồ hôi rồng, ai tắm sẽ đuợc hưởng 1 lần hồi sinh trong đời. Rồi nhóm bạn lại vượt qua con sóng đại hồng thủy hiểm trở để đến được doanh trại vương quốc. Tại đây, nhóm bạn đã tiêu diệt được lão Nhện Độc của quỷ vương cứu thành Ađen khỏi hiểm trở. Và rồi, đại tướng Ma Mút của quỷ vương cũng bị tiêu diệt. Kilét, trước là ông lão mặt vẹt hôm trước, vốn là con vẹt cưng của quỷ vương đã cướp được túi thần kì của Đôđôrêmon... Bữa tiệc đêm đó, trong lúc mọi người đang ăn thì bố Nôbita tắc nguồn máy giấc mơ. Đôrêmon đành phải trả lại cổ máy cho thế kỉ 25 nhưng họ không tới kịp. Trong lúc hoang mang, bỗng Xuxuka, người dẫn đường kiện cáo họ về việc tự tiện trốn thoát khỏi giấc mơ. Đôrêmon lúc đó mới biết mình đã bị mất túi thần. Xukan - là nhân vật trong mơ của Xuka cũng tham gia câu chuyện. Nhưng không có nhân vật trong mơ của Chaien và Xêkô đến cuối truyện. Xukan phát hiện cái túi thần kì bị cướp và phóng to thanh kiếm bạc của Nônôbita, nhờ thế mà chàng đã giết được quỷ vương Ôrôđôm... Vương quốc Yumê trở lại hòa bình, Xukan hiện nguyên hình về hoàng cung, Nonôbita trở thành phò mã nhưng chưa kịp thấy mặt công chúa thì người bán hàng ở thế kỉ 25 đã lấy lại máy giấc mơ. Đôrêmon, Nôbita và Xuka trải qua một giấc mơ êm đềm.'),
(9, 'Số đỏ', 'Vũ Trọng Phụng', 120000, 5, 'Sodo.png', 'Mọi chuyện bắt đầu khi bà Phó Đoan đến chơi ở sân quần vợt nơi Xuân tóc đỏ làm việc. Vì Xuân tóc đỏ xem trộm 1 cô đầm thay đồ nên bị cảnh sát bắt giam và được bà Phó Đoan bảo lãnh. Sau đó, bà Phó Đoan giới thiệu Xuân đến làm việc ở tiệm may Âu Hóa, từ đó Xuân bắt đầu tham gia vào việc cải cách xã hội. Nhờ thuộc lòng những bài quảng cáo thuốc lậu, hắn được vợ chồng Văn Minh gọi là \"sinh viên trường thuốc\", \"đốc tờ Xuân\". Hắn gia nhập xã hội thượng lưu, quen với những người giàu và có thế lực, quyến rũ được cô Tuyết và phát hiện cô Hoàng Hôn ngoại tình. Xuân còn được bà Phó Đoan nhờ dạy dỗ cậu Phước, được nhà sư Tăng Phú mời làm cố vấn cho báo Gõ Mõ. Vì vô tình, hắn gây ra cái chết cho cụ cố tổ nên được mọi người mang ơn. Văn Minh vì nghĩ ơn của Xuân nên dẫn Xuân đi xóa bỏ lý lịch trước kia rồi đăng ký đi tranh giải quần vợt nhân dịp vua Xiêm đến Bắc Kì. Bằng thủ đoạn xảo trá, hắn làm 2 vận động viên quán quân bị bắt ngay trước hôm thi đấu nên Xuân được dịp thi tài với quán quân Xiêm. Vì để giữ tình giao hảo, hắn được lệnh phải thua. Kết thúc trận đấu, khi bị đám đông phản đối, Xuân hùng hồn diễn thuyết cho đám đông dân chúng hiểu hành động \"hy sinh vì tổ quốc của mình\", được mời vào hội Khai trí tiến đức, được nhận huân chương Bắc Đẩu bội tinh và cuối cùng trở thành con rể cụ cố Hồng.'),
(10, 'Hoàng Tử Bé', 'Antoine de Saint-Exupéry', 100000, 4, 'HoangTuBe.png', 'Câu chuyện kể về một phi công bị rơi máy bay giữa sa mạc và gặp một cậu bé kỳ lạ – Hoàng tử bé, đến từ một hành tinh rất nhỏ. Qua những cuộc trò chuyện, Hoàng tử bé kể về hành trình rời quê hương của mình, nơi cậu sống cùng một bông hoa hồng kiêu kỳ mà cậu yêu thương.\r\n\r\nTrên đường đi, cậu ghé qua nhiều hành tinh khác nhau và gặp những người lớn kỳ quặc (vua, kẻ khoe khoang, người nghiện rượu, nhà kinh doanh…), qua đó phê phán sự vô lý, cứng nhắc của thế giới người lớn.\r\n\r\nKhi đến Trái Đất, cậu gặp cáo – người đã dạy cậu bài học quan trọng: “Chỉ có trái tim mới nhìn thấy rõ. Điều cốt lõi là vô hình trước mắt.” Nhờ đó, cậu nhận ra giá trị thực sự của tình yêu và trách nhiệm đối với bông hoa của mình.\r\n\r\nCuối cùng, Hoàng tử bé quyết định trở về hành tinh của mình, để lại cho phi công và người đọc những suy ngẫm sâu sắc về tình yêu, tình bạn và cách nhìn thế giới bằng trái tim thay vì lý trí khô khan.'),
(11, 'Cuốn theo chiều gió', 'Margaret Mitchell', 120000, 4, 'CuonTheoChieuGio.png', 'Câu chuyện xoay quanh cuộc đời của Scarlett O’Hara – một cô gái xinh đẹp, mạnh mẽ nhưng ích kỷ, sống tại miền Nam nước Mỹ trước và trong thời kỳ Nội chiến Hoa Kỳ.\r\n\r\nBan đầu, Scarlett yêu Ashley Wilkes nhưng không được đáp lại vì anh đã đính hôn với Melanie – một người phụ nữ hiền hậu. Dù vậy, Scarlett vẫn cố chấp theo đuổi Ashley, đồng thời kết hôn nhiều lần vì mục đích cá nhân và để tồn tại trong hoàn cảnh khó khăn.\r\n\r\nChiến tranh nổ ra làm thay đổi hoàn toàn cuộc sống: gia đình Scarlett mất gần như tất cả, cô phải tự mình gồng gánh, tìm cách sinh tồn và bảo vệ điền trang Tara. Trong quá trình đó, cô dần trở nên thực tế, cứng rắn và tham vọng hơn.\r\n\r\nBên cạnh cô là Rhett Butler – một người đàn ông từng trải, hiểu rõ bản chất của Scarlett và yêu cô theo cách riêng. Tuy nhiên, vì sự mù quáng trong tình cảm dành cho Ashley và tính cách ích kỷ, Scarlett không nhận ra tình yêu của Rhett cho đến khi quá muộn.\r\n\r\nCuối cùng, Rhett rời bỏ cô. Khi nhận ra mình thực sự yêu Rhett, Scarlett quyết tâm giành lại anh với câu nói nổi tiếng: “Ngày mai là một ngày khác.”'),
(12, 'Chiến tranh tiền tệ', 'Song Hongbing', 100000, 10, 'ChienTranhTT.png', 'Cuốn sách đưa ra quan điểm rằng lịch sử kinh tế thế giới không chỉ bị chi phối bởi chính phủ mà còn bởi các gia tộc tài chính lớn (như Rothschild, Rockefeller…). Theo tác giả, những thế lực này đã:\r\n\r\nKiểm soát hệ thống ngân hàng và tiền tệ toàn cầu\r\nGây ảnh hưởng đến các cuộc khủng hoảng kinh tế\r\nThậm chí có vai trò trong một số cuộc chiến tranh lớn\r\n\r\nTác phẩm giải thích cách tiền tệ trở thành công cụ quyền lực, thông qua:\r\n\r\nNgân hàng trung ương\r\nNợ công\r\nViệc phát hành và kiểm soát tiền\r\n\r\nNgoài ra, sách cũng đề cập đến sự trỗi dậy của các đồng tiền mạnh và dự đoán về tương lai hệ thống tài chính thế giới.');

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `nguoidung`
--
ALTER TABLE `nguoidung`
  ADD PRIMARY KEY (`TenDangNhap`);

--
-- Chỉ mục cho bảng `sach`
--
ALTER TABLE `sach`
  ADD PRIMARY KEY (`Id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
