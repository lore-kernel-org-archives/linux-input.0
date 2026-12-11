Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.209.10.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021554;
	b=m583R6PBzlpJ4bzueqO8BsqPxB8VhQs4ZRujHJaInmR8avRnr6GxC2rVt1tTEMtEJsMq
	 BTCD4Qkn+KhlCEhTZ+7mduazcjZE0QqOVSCKtElDpzK1dUQJeaOmQwGkjed+by+Qeca9E
	 9gWyePuTNWyX7rPS1SpIowNUfx39W2o5QL5ZEZxQBWJ0qhs5hyMMluRqTB6Ox7PIK3xnF
	 pA4tcRZTJ2rnGXHCBukzhs++vxAdo0xzIcT6jFeV5N11ftP+TcBYNwA87mDMb+5hvO/xz
	 ShO3J2vUgEU/PZgbbaRwZgb18qEZK5NMeAoxtBOaIkq9BG0Idtz+DFWJMAwOkwSvftA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021554;
	h=DMARC-Filter:Received:x-libjamoibt:DKIM-Signature:X-Hornet-Cause:
	 X-Hornet-Score:X-Hornet-Verdict:X-CNFS-Analysis:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CMAE-Envelope;
	bh=afwNO+fHdSKHuNnOVXLUtvLpKTJJjxOolfHb0omvxcY=;
	b=OlzydNvPz4DosAImALLKttTlHuN3oRaFTP5MN2D1Bnd3MtOQPKBuW7rxT0Qd1vAPXaHl
	 Mq9crttGAjNQsuRvjhEibu+ZIgvO9g/mqggDjSx2CRvUEaCFUcaztXoMRAMQyKlKQSNBo
	 Toj1d7qNO2fdJPSiD0jT6MHBjGddY22E6rNaPTiC+qL5z9feXg+WL2CNT8ooJGJov+D/7
	 tuxjJgfU5misxBYNU+vpvwKnOCqddC7F1AVRFLej/iNo89DXIhepC22CTIYfUYnDA7YXO
	 4EU6wlpV+WaVR5OEhY5RW2hlD/UCsCK3N0bWsmg+eWhLUlFbbr1lvV7Gkus0gr7LIrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=libero.it;
	spf=pass smtp.mailfrom=libero.it;
	dkim=pass header.d=libero.it header.i=@libero.it header.a=rsa-sha256 header.s=s2021 header.b=nCsJeYEm;
	arc=none smtp.remote-ip=213.209.10.32
Received: from libero.it (smtp-32.italiaonline.it [213.209.10.32])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41F50606A33B
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 20:39:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41F50606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=libero.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=libero.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=libero.it header.i=@libero.it header.a=rsa-sha256 header.s=s2021 header.b=nCsJeYEm
Received: from SteamGame ([212.24.26.3])
	by smtp-32.iol.local with ESMTPA
	id c7O3xcogipOX7c7OTxULhC; Fri, 11 Dec 2026 21:39:05 +0100
x-libjamoibt: 1601
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=libero.it; s=s2021;
	t=1797021545; bh=afwNO+fHdSKHuNnOVXLUtvLpKTJJjxOolfHb0omvxcY=;
	h=From;
	b=nCsJeYEmnIHVt3+v8aWk1fSjKCkFgj7JeqaQ5r7b0hRod5HIPBFL6AyB+ETByF1wV
	 nnozgTfNurU4u0ll6Za3xnUsp6YhyDGlnknMH2R6qTu9XFrWLJKULdccVSeQ4GvilC
	 x83K/Ya7rFBDz2qTcM4PNYVZP3+cjfBM3acJRkwuFuJHP82h5L1uGhUVvzHr/VNaiD
	 ToE1a1cj6ito1HAIgJP0egZwCyI4nTLKiD0c8pLqDu3Y3qJLvsL3P7f6IFtMFezqfZ
	 /+itN1zFxUDjD/aXtdxPv1HUHUzetgAa3pD779xbzUORfo2FinMDBk6iNJijtrq3lI
	 4IokyhbrJCKkw==
X-Hornet-Cause: gggruggvucftvghtrhhoucdtuddrgeefjedrtddugdduuddtudekucdltddurdegfeeirddtvddmucetufdoteggodetrfdotffvucfrrhhofhhilhgvmecukffvtefnkfetqffpnffkpffgpdfqfgfvnecuuegrihhlohhuthemuceftddtnecunecujfgurhephffvvefufffkofgggfestdekredtredttdenucfhrhhomheptehlvghsshgrnhgurhhoucfvuhhrnhgrthhurhhiuceorghlvghsshgrnhgurhhothhurhhnrghtuhhriheslhhisggvrhhordhitheqnecuggftrfgrthhtvghrnhepgfefvdekjedtudevgfdvhefhuedtueelffejjeehvedtvdekveehjeeggffguedvnecukfhppedvuddvrddvgedrvdeirdefnecuvehluhhsthgvrhfuihiivgeptdenucfrrghrrghmpehinhgvthepvdduvddrvdegrddviedrfedphhgvlhhopefuthgvrghmifgrmhgvpdhmrghilhhfrhhomheprghlvghsshgrnhgurhhothhurhhnrghtuhhriheslhhisggvrhhordhithdpoffvtefjohhsthepshhmthhpqdefvddrihholhdrlhhotggrlhdpmhhouggvpehsmhhtphhouhhtpdhnsggprhgtphhtthhopeeipdhgvghokffrpefkvfdprhgtphhtthhopehjihhkohhssehkvghrnhgvlhdrohhrghdprhgtphhtthhopegsvghnthhishhssehkvghrnhgvlhdrohhrghdprhgtphhtthhopehtohhmrghsiidrphgrkhhulhgrrdhofhhitghjrghlnhihsehgmhgrihhlrdgtohhmpdhrtghpthhtohepohhlvghgse
X-Hornet-Score: 0
X-Hornet-Verdict: clean
X-CNFS-Analysis: v=2.4 cv=ccXiaHDM c=1 sm=1 tr=0 ts=6b1c5f69 cx=a_exe
 a=YI0wLCxogft6gwSgME9GDQ==:117 a=YI0wLCxogft6gwSgME9GDQ==:17
 a=yMpbaM4mowm44g3BuB4A:9
From: Alessandro Turnaturi <alessandroturnaturi@libero.it>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: tomasz.pakula.oficjalny@gmail.com,
	oleg@makarenk.ooo,
	linux-input@vger.kernel.org,
	Alessandro Turnaturi <alessandroturnaturi@libero.it>
Subject: [PATCH] HID: universal-pidff: Add PXN VD10 Direct Drive wheelbase
Date: Fri, 11 Dec 2026 21:38:02 +0100
Message-ID: <20261211203802.814012-1-alessandroturnaturi@libero.it>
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
Content-Transfer-Encoding: 8bit
X-CMAE-Envelope: MS4xfDF8xSKNRx5JvJX4kn8Enbam8zbMXwfRY9dNVwhSC08+H4peJ+8LdLjPvEE1t7L2oThxCEVsd91d8O60MRY5txOWVVghueS5rRIEclx3jClhqRq4h964
 FgXGssOKHS8Ey/yECpsExvt4rUR6rR9llkFrZEg+nAHM89XuXeW6tOYN9d0knnDtp9np735nta35bWWFoPgmpBrsfNze2uqNi+GnXrGaYgTpSQi8Km0lA/t9
 4lBMygOXH9KtePrfoTdcAq99QB+s2Oi7jeJS47yaBzC6DkupRInqJU7wJuFcnjKdSJJDU2QEZNm/zPOM8lauSbSHKj5V5LC1X1dBeZzQsSoZVBwQOJ2sLWgU
 jkAHctiG0EEJVbaFh/hDWRhBmHb2NQ==

Add device ID for the PXN VD10 Direct Drive wheelbase (VID 0x36e6,
PID 0x4003) to hid-universal-pidff so it benefits from extended button
range (>80 buttons for rims such as PXN GT ONE).

Note: Interfaces 01 and 02 expose vendor-specific HID reports used in
userspace for rim RGB LEDs and telemetry keep-alive.

Tested-on: Linux 7.3.7-2-cachyos x86_64
Signed-off-by: Alessandro Turnaturi <alessandroturnaturi@libero.it>
---
 drivers/hid/hid-ids.h             | 3 +++
 drivers/hid/hid-universal-pidff.c | 2 ++
 2 files changed, 5 insertions(+)

diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index 85902527f3..9dcb14a34e 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -1246,6 +1246,9 @@
 #define USB_DEVICE_ID_PULSAR_1KHZ	0xf508
 #define USB_DEVICE_ID_PULSAR_4KHZ	0xf509
 
+#define USB_VENDOR_ID_PXN		0x36e6
+#define USB_DEVICE_ID_PXN_VD10		0x4003
+
 #define I2C_VENDOR_ID_QTEC              0x6243
 
 #define USB_VENDOR_ID_QUANTA		0x0408
diff --git a/drivers/hid/hid-universal-pidff.c b/drivers/hid/hid-universal-pidff.c
index f1854cfe42..bc9a0b6d72 100644
--- a/drivers/hid/hid-universal-pidff.c
+++ b/drivers/hid/hid-universal-pidff.c
@@ -183,6 +183,8 @@ static const struct hid_device_id universal_pidff_devices[] = {
 	  .driver_data = HID_PIDFF_QUIRK_PERIODIC_SINE_ONLY },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_LITE_STAR, USB_DEVICE_ID_LITE_STAR_GT987),
 	  .driver_data = HID_PIDFF_QUIRK_PERIODIC_SINE_ONLY },
+	{ HID_USB_DEVICE(USB_VENDOR_ID_PXN, USB_DEVICE_ID_PXN_VD10),
+	  .driver_data = HID_PIDFF_QUIRK_FIX_CONDITIONAL_DIRECTION },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ASETEK, USB_DEVICE_ID_ASETEK_INVICTA) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ASETEK, USB_DEVICE_ID_ASETEK_FORTE) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ASETEK, USB_DEVICE_ID_ASETEK_LA_PRIMA) },
-- 
2.56.1

