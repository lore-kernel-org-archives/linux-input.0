Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797092874;
	b=JJ8dNPEVKDxhdL78b9gAr++TcJYwXaXzJxDL+NxT0alK06iyt2RTx++7y4bsZjl91qo7
	 MGybmTfOfFMb8P5TsTUAhNYq6TLyDMRy+x6OOAvnyAtHX9ErQV2vbZ6H2250JttNHCXOi
	 FiejJDFDVVdnEA0XrGm8ttmKfqLlxpvql+NXN3hx00/Ztu3u8XXSvSj3NduO9skSUpvWr
	 KrUnrmyA7Zrpwi6bu1vrJgfFPCNh7jJrlq68kVPBvYiq9d/cSRdcdFFRghKONUaiq2U0l
	 4jMNXuT5x0uZ9YA05CaPz/E46AiMyvHPPSJeVgg8YEiEQ62sLLOR+4O95BrfQtuuP2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797092874;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=pLmbu3PLltHIxRZd32lvh0lMhcWLYBzLvic/mUYXQ0M=;
	b=p7yAQbFYtinKi/ictR90S+UB0zSywnkZSlIsYjUgClrPCnOCeu34HIrAO8Q7+fzdio4+
	 NI02xv9IT/AVdlqkmB603FYrla2DOuc/VzXiHzuU3mRwHexWth7NS4SCtiuQ6lUJpOEQC
	 WGbcwrJxk8EyMwMiaoACzB4m2ieqzFgCLMDVTwV8t5ZnoLWS585176D7j6Iinwchlq4hK
	 xWSKVfTSZ9iEXfxtK1XWOs1IB/HUFgbP1NKSk1xOlaS8V5Naq2gRbsXw12hqvqWOJhMz8
	 Cnrix/mG4hejnqjTAblBZXBAuRNUdr8GmKp9UP23ZQDXAFShUZ3O5tEjmU6stqxR21g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F0MLCnMy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 181EA606A31D
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 16:27:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F0MLCnMy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C90E91F00936;
	Sat, 12 Dec 2026 16:27:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797092873;
	bh=pLmbu3PLltHIxRZd32lvh0lMhcWLYBzLvic/mUYXQ0M=;
	h=From:To:Cc:Subject:Date;
	b=F0MLCnMy8p85gCTGm7wrXxXy6jtbFM59G8Y+TDcensVh+6wTCvbxUJ06UUNwMqboD
	 eY2YI8iFQ6kEObNummLg+xIZ+DsHUUPv9RTUuEeL0m0uiIUhTQGyq4rqrTkKEVtqLz
	 Wc8haOnWqa02oukRKbz8NqKlhT16B8YoWb5itK2VFzoqK6veaWJXdyirt0u1Dcjg7o
	 3vt3qTNiYes7HmgHdDACmP6EIQEY6DPlJIIKFGhvNa8mNaxX/rmDvgjMSTYb2+Tat/
	 106L6TSYrkFTkTy9qEDaWJR3012vQSIzm9BwTgqEcwPIPADYV0HAXG470qAX/6ZQRL
	 FQrNtgu+Inu2w==
From: Thorsten Blum <blum@kernel.org>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Thorsten Blum <blum@kernel.org>,
	linux-input@vger.kernel.org
Subject: [PATCH 1/2] Input: amikbd - mark amikbd_keycode as __initconst
Date: Sat, 12 Dec 2026 17:26:53 +0100
Message-ID: <20261212162655.296507-3-blum@kernel.org>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=764; i=blum@kernel.org; h=from:subject; bh=qPjpamm/6reaMHdRC5KfRmEgbDx6+vVDaoZiC7c4z30=; b=owGbwMvMwCUWt7pQ4caZUj3G02pJDNmypeczVn5tO/sm7pyuX92Bc/Omuctrih88fVdjaebXs nonr1dcHaUsDGJcDLJiiiwPZv2Y4VtaU7nJJGInzBxWJpAhDFycAjCRpV6MDKc3dYlcfP52w++8 Fzv/NAu5TWku2Habf9JnkW88fzwlKmcy/LO6Er/d3um5qv8Mpl4PpU8dCeaXet5Zd61QnORypc5 dlwkA
X-Developer-Key: i=blum@kernel.org; a=openpgp; fpr=1D60735E8AEF3BE473B69D84733678FD8DFEEAD4
Content-Transfer-Encoding: 8bit

Declare the read-only amikbd_keycode table as const and mark it as
__initconst because it is only used during initialization.

Signed-off-by: Thorsten Blum <blum@kernel.org>
---
 drivers/input/keyboard/amikbd.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/input/keyboard/amikbd.c b/drivers/input/keyboard/amikbd.c
index ecfae0b0b6aa..ab2b1741c084 100644
--- a/drivers/input/keyboard/amikbd.c
+++ b/drivers/input/keyboard/amikbd.c
@@ -27,7 +27,7 @@ MODULE_DESCRIPTION("Amiga keyboard driver");
 MODULE_LICENSE("GPL");
 
 #ifdef CONFIG_VT
-static unsigned char amikbd_keycode[0x78] __initdata = {
+static const unsigned char amikbd_keycode[0x78] __initconst = {
 	[0]	 = KEY_GRAVE,
 	[1]	 = KEY_1,
 	[2]	 = KEY_2,
