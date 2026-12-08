Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.209.10.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796722551;
	b=At+6BhRiJhbw1hzEoLnEUGRlnp9LYTtBJc3WFj5GQhkrhxMnlxBd6PVcx10xh/gEEIFO
	 J3/u5zj4y3Lh2qKBV+R2xOuA3LhtsBxsX28Q0EhsIwT/KHTplBgI0i7GSCeUAYzCqVrDK
	 lMTMN87nho8nL7STTRJ3dEPGkqrO0qnViCLNv4duwmmF4Zn+5hNDkfzyeF+YNzkIcWJvK
	 AEPGk1m0QlNbGcTGRYbTJ7k/rKZqPSeOv1SI8O6nnpW7o1QrMC+QTgrVMAQs4Nr7gIIdB
	 2Q6MzscTbt86IwwArziFBd+p16y7Q1Bzk5tpVHeDSntuH9ccHproICFx/i+x82v4cvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722551;
	h=DMARC-Filter:Received:x-libjamoibt:DKIM-Signature:X-Hornet-Cause:
	 X-Hornet-Score:X-Hornet-Verdict:X-CNFS-Analysis:Message-ID:Date:
	 MIME-Version:User-Agent:Content-Language:To:Cc:From:Subject:
	 Content-Type:Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=JiPiXaCoEq29WyD8juSGZBiuoFKAZXMxzbW06bL9iLM=;
	b=aCZTVg86kZ+b2anL4B0/kTd27VSRqqsstcrEZWSGQ/ggsfXuwZVFiDu5+Bmz2goIqZXO
	 mIqXZSTNB43Vf7rOD6XzJI3jzMhjU8MT0fOVICsQAvn53y+L6QEW7c2h+D9GYjn0ViOd+
	 LQBdWiS1YsVXCqJ/cU0/oDQk9RAAN9h8bBzjlaaBePF49Zlr7JILDoXlzamR9cgg2EDy5
	 6OtUuTn3Osya2S8SPjRm4r4dvJmCUb7gE6hRHWNqNrLNr0rAlJjVRM0MsuctXFYGKSu6y
	 LE8epQEyzZ/bSU+lKYjVgrbllSJrJtLqjUkYvsL1MGvxQoRDmvJ6OElbhlwYcsJKdCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=libero.it;
	spf=pass smtp.mailfrom=libero.it;
	dkim=pass header.d=libero.it header.i=@libero.it header.a=rsa-sha256 header.s=s2021 header.b=n2+rKSmc;
	arc=none smtp.remote-ip=213.209.10.32
Received: from libero.it (smtp-32.italiaonline.it [213.209.10.32])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3E20606A33B
	for <linux-input@vger.kernel.org>; Tue,  8 Dec 2026 09:35:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3E20606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=libero.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=libero.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=libero.it header.i=@libero.it header.a=rsa-sha256 header.s=s2021 header.b=n2+rKSmc
Received: from [192.168.1.19] ([212.24.26.3])
	by smtp-32.iol.local with ESMTPA
	id arbpxcNGCjSuUarbpx2wUR; Tue, 08 Dec 2026 10:35:42 +0100
x-libjamoibt: 1601
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=libero.it; s=s2021;
	t=1796722542; bh=JiPiXaCoEq29WyD8juSGZBiuoFKAZXMxzbW06bL9iLM=;
	h=From;
	b=n2+rKSmc9zhpCafwGMwHLqqmXNdiY/+rGvoLqoVqH3mBPXNyDIHmSztrakPZTUkfZ
	 Ez9UIsqKmTmrfBKP/457qgwvw/8535vWNWXDepeByvSeHXdZaLsUzb/UI4VSp6NXls
	 AKiNQfVxP5OMkW1wWTeuFyfF/3rS+qz8nfTuPC3YBGgxTmQpRtFlFism9Y0Dr9jP9t
	 Vrl1g0xG1om1ZsFoTsiOVDdPT3BgKnE+k1AuILMa+diMthkhbTZejrbb9qOsOd3nnD
	 KqneN97nprVnQBDEke1C3TzGtwEcTu7stqjuZZ3EUtR8KtZgURC/0/dOEP1m/+E+wS
	 EnDFyktD5KZ5A==
X-Hornet-Cause: gggruggvucftvghtrhhoucdtuddrgeefjedrtddugdelleeljeculddtuddrgeefiedrtddvmdcutefuodetggdotefrodftvfcurfhrohhfihhlvgemucfkvfetnffktefqpffnkffpgfdpqfgfvfenuceurghilhhouhhtmecufedttdenucenucfjughrpefkffggfgfvvefhufgtgfesthekredttddvjeenucfhrhhomheptehlvghsshgrnhgurhhoucfvuhhrnhgrthhurhhiuceorghlvghsshgrnhgurhhothhurhhnrghtuhhriheslhhisggvrhhordhitheqnecuggftrfgrthhtvghrnhepudeiteelveelgfejgfevfffgfedugfevtddtjeejvdeuueehjefhgfekfeetgfeunecukfhppedvuddvrddvgedrvdeirdefnecuvehluhhsthgvrhfuihiivgeptdenucfrrghrrghmpehinhgvthepvdduvddrvdegrddviedrfedphhgvlhhopegludelvddrudeikedruddrudelngdpmhgrihhlfhhrohhmpegrlhgvshhsrghnughrohhtuhhrnhgrthhurhhisehlihgsvghrohdrihhtpdfovfetjfhoshhtpehsmhhtphdqfedvrdhiohhlrdhlohgtrghlpdhmohguvgepshhmthhpohhuthdpnhgspghrtghpthhtohephedpghgvohfkrfepkffvpdhrtghpthhtoheplhhinhhugidqihhnphhuthesvhhgvghrrdhkvghrnhgvlhdrohhrghdprhgtphhtthhopehjihhkohhssehkvghrnhgvlhdrohhrghdprhgtphhtthhopehtohhmrghsiidrphgrkhhulhgrrdhofhhitghjrghlnhihsehgmhgrihhlrdgtoh
X-Hornet-Score: 0
X-Hornet-Verdict: clean
X-CNFS-Analysis: v=2.4 cv=Vr0Txe2n c=1 sm=1 tr=0 ts=6b17cf6e cx=a_exe
 a=YI0wLCxogft6gwSgME9GDQ==:117 a=YI0wLCxogft6gwSgME9GDQ==:17
 a=IkcTkHD0fZMA:10 a=HGtHNy2hbrhMQZMGSCoA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
Message-ID: <7570e2dc-65d8-47c4-8ef1-2e1fcce8dc29@libero.it>
Date: Tue, 8 Dec 2026 10:35:41 +0100
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: linux-input@vger.kernel.org
Cc: jikos@kernel.org, tomasz.pakula.oficjalny@gmail.com, oleg@makarenk.ooo,
 bentiss@kernel.org
From: Alessandro Turnaturi <alessandroturnaturi@libero.it>
Subject: [PATCH] HID: universal-pidff: Add PXN VD10 Direct Drive wheelbase
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CMAE-Envelope: MS4xfK2Sm+NwmvQqOLVVYtDWBcH7ciPu8653Hx+WCMaRWrLuPw/3u//XmmYX5CKaNq5hlVQckZEefvoBQBeV4dq1Xibeg+a/HGbnSDGVEptZLcuc3vy3IfnU
 lqeEr4h5N/XqngZNy9PYlUBBnQvAi0kObmzCx/Yk33nI85iccG4UwWq8JAertD5hFEofY8Oa1y2qO9u1cbu7TZDIGyhPJQVfnGmFVknNKGf3ffa/YtEooMM6
 +0TjJU1R+KWKcGU8sfF45HGUJ8FuQuejjfy0zwtcKNIYKZ9xrO/LHPnF55+MljoRQAs9oWi59EVJ2vacWiJddqOZtEkfO9ugOw4JaUkTJvU=

 From f4ee2f49fa57b4776e25203f0ec11c1168d36f5b Mon Sep 17 00:00:00 2001
From: Alessandro Turnaturi <alessandroturnaturi@libero.it>
Date: Tue, 8 Dec 2026 10:34:19 +0100
Subject: [PATCH] HID: universal-pidff: Add PXN VD10 Direct Drive wheelbase

Add device ID for the PXN VD10 Direct Drive wheelbase (VID 0x36e6, PID 
0x4003) to hid-universal-pidff so it benefits from extended button range 
(>80 buttons for rims such as PXN GT ONE) and high-precision axis 
fuzz/flat defaults.

Note: Interfaces 01 and 02 expose vendor-specific HID reports used in 
userspace for rim RGB LEDs and telemetry keep-alive.

Tested-on: Linux 7.3.7-2-cachyos x86_64
Signed-off-by: Alessandro Turnaturi <alessandroturnaturi@libero.it>
---
  drivers/hid/hid-ids.h             | 3 +++
  drivers/hid/hid-universal-pidff.c | 1 +
  2 files changed, 4 insertions(+)

diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index f84166707..0f0d880ce 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -1263,6 +1263,9 @@
  #define USB_DEVICE_ID_PULSAR_1KHZ    0xf508
  #define USB_DEVICE_ID_PULSAR_4KHZ    0xf509

+#define USB_VENDOR_ID_PXN        0x36e6
+#define USB_DEVICE_ID_PXN_VD10        0x4003
+
  #define I2C_VENDOR_ID_QTEC              0x6243

  #define USB_VENDOR_ID_QUANTA        0x0408
diff --git a/drivers/hid/hid-universal-pidff.c 
b/drivers/hid/hid-universal-pidff.c
index f1854cfe4..aaab706e1 100644
--- a/drivers/hid/hid-universal-pidff.c
+++ b/drivers/hid/hid-universal-pidff.c
@@ -188,6 +188,7 @@ static const struct hid_device_id 
universal_pidff_devices[] = {
      { HID_USB_DEVICE(USB_VENDOR_ID_ASETEK, 
USB_DEVICE_ID_ASETEK_LA_PRIMA) },
      { HID_USB_DEVICE(USB_VENDOR_ID_ASETEK, 
USB_DEVICE_ID_ASETEK_TONY_KANAAN) },
      { HID_USB_DEVICE(USB_VENDOR_ID_TURTLE_BEACH, 
USB_DEVICE_ID_TB_VELOCITYONE_RACE)},
+    { HID_USB_DEVICE(USB_VENDOR_ID_PXN, USB_DEVICE_ID_PXN_VD10) },
      {}
  };
  MODULE_DEVICE_TABLE(hid, universal_pidff_devices);
-- 
2.56.1

