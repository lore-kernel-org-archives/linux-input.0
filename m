Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796349385;
	b=rARpJVa03GM5TpfV8UlfViRm4+pPj9pXu8042+N/4BkifFDdxvD2z46eL9wro6fgQoYC
	 nHQbEaZCyfRsGs+/18VX+mlLNUs5l2zO25V2wuJRMsFlWh6LuXgjLFt6VyUEF7hwaf3DS
	 o+2lZadbq31+ou8wHYIdVBViN291PLK/P637jTDDqVhf8lSogT8UxK2iBwOCKxvyxSg5y
	 ApwOlcEvkKoKW0vw0TkKW3gabQwKkiTox/vSnmppnHCugVk4fkUB/ctaNWtfzGpxWIEoR
	 0WGCNtHB73dAJVTlL8TTLplDieujtrxI7Fhoign9NIyhvtYcoMFtRpExUrQ5KDiV0EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796349385;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Fsd5YY5q77oo3BKMrGUUcTpnjdPHqYh4hEqVW2FhLN8=;
	b=w5T6IOERwfhkezRx6Pl+QR5xFP5Lc38pPhDCrxZMwzRiN8vpb9MKnxwYVdzESm2eEr3V
	 Gs9xVMOkHiET3OaogqMkC7qp902lPiM3szj9lqZ+hKPQ0OckN5mwx4N46ECsA2Z1uy85C
	 MOkejw6ofbRVtMnTc/9a7zoxjRSrUxlXuVeQKl7Qwh2wFqDwCyJptU5x7ffxKZBeMKfX/
	 Wu5G4VWQs3O4cM7+HMuEtej0cjqyffWSed3PISH3HJv8SFclV1lzTrfMoifw7flj6hJoE
	 RWFijATkbKiHJ/L7e3twixtqYVWPs86IWoMnTywP++PlC+vO/dcfQQaFqokO4QuL/nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UI0dhhB6;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F178D606A322;
	Fri,  4 Dec 2026 01:56:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F178D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UI0dhhB6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Fs
	d5YY5q77oo3BKMrGUUcTpnjdPHqYh4hEqVW2FhLN8=; b=UI0dhhB662+vp5TiXU
	Bn1xNy64+hVqVOQVD4Lyt1iNCQ9LO96y3nGfy8RPoJmizHdkphwTtgM3wUlYGSJ3
	hBtfqFNHE46+p0dPDEYidOCP2Lydi5aHTz8QeUwRslybVMOIJXT8sVMxh+JYGive
	xL4WP789yWPpsVjdPPQ23EED4=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wDXX6PDHRJraEzYLQ--.39887S2;
	Fri, 04 Dec 2026 09:56:20 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Pengpeng Hou <hppiscas@163.com>
Subject: [PATCH] Input: n64joy - depend on INPUT=y
Date: Fri,  4 Dec 2026 09:56:17 +0800
Message-ID: <179634937775.74470.7823080482647997053@163.com>
X-Mailer: git-send-email 2.50.1
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wDXX6PDHRJraEzYLQ--.39887S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJr1DtF18CryDtw48Ary5urg_yoW8Xw4rpF
	Z8ta4jkr4DXa1Yya1UtFyfuFyUKas7JFy5uFs8G34UZr98urWI9rZ8Ka43JFWUAwn7Aw1j
	qr9YgF4jyFWDCwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JU573DUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7gTXoGsSHcR2WQAA3S

INPUT_JOYSTICK and the N64 joystick option can both be y when INPUT=m.
The N64 object is then selected for a built-in target below a modular
directory.

Only offer the boolean N64 option with INPUT=y. Leave board selection
and the built-in configuration unchanged.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 3bdffa8ffb45 ("Input: Add N64 controller driver")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
The original patch was prepared with Gemini. Codex assisted with this
review and revision (Assisted-by: gpt 5).
Using a Nintendo 64 MIPS configuration with VT disabled, Kconfig
previously accepted the driver with INPUT=m. After the change it was
disabled with INPUT=m and remained available with INPUT=y. This was a
Kconfig test using the kernel dummy cross tools; no target binary was
built.

 drivers/input/joystick/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/input/joystick/Kconfig b/drivers/input/joystick/Kconfig
index 7755e5b454d2cb8d1b8ec8295647c4a47d787d8c..6323e398f3580c01cbb432139472d5715533577a 100644
--- a/drivers/input/joystick/Kconfig
+++ b/drivers/input/joystick/Kconfig
@@ -395,7 +395,7 @@ config JOYSTICK_FSIA6B
 
 config JOYSTICK_N64
 	bool "N64 controller"
-	depends on MACH_NINTENDO64
+	depends on MACH_NINTENDO64 && INPUT=y
 	help
 	  Say Y here if you want enable support for the four
 	  built-in controller ports on the Nintendo 64 console.

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106

