Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798390377;
	b=p8htFczJyDVUUHaE3l7bcG+DTZzmwtF2YVUCRskszalidW5RruiqKxGGqQQkMg56/RYC
	 gKZ641O5ygue4pvTpPCajIfwSubU+raSNrMI8SDqA0B8OrAkhNAOlGxJ+K6kZ67uO7hw0
	 InqulHzjBGcOGiVe+yMuzmT8ad6h4LKNPx2QMQLtWRvNkwZpPk2l9DX6dZCN5akIXm26U
	 fOi1I1zz1P4vrvt0/ZJnXHObQKRVl7pHukwJh6Bv4DYLocju/01R+uG9zKfyJC41N4E0Y
	 ts+cnbVTqFo5nMaWFLEG1UcRYVK7mAv4S7H/EclhT8IV7XDmeYcvMq5XGy/LU3WRsXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798390377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=+0oSYuOI7AnPbstQtdGxRdyRqOLSgRxo+KuRumVdoqc=;
	b=FIVz1r1oZwYfcdywEzTpobX9lneKaQf4+gPRkp7uYf+H+XhjoR+aHZWM5GptZ34yrK4q
	 8tHQP8gdmt6dhQOpzNxDt2jNhR1vIMPRRPEWIhVM3ApL2rjMd5V4MlJ8iB0ZpYNrPYPhn
	 ju9cFIuDYRrK8dt02FRGT5EYvrQAbg+rbMrgFGoBaji0lDLgRVrIRlzkJDGmmMypIoeua
	 ExOTJB5DP+S7cBD9fVxKdaLPG2uI/v7WPvJL9gyEI3ke5RLyYaPxbQxxnz3dIan/UJ8y9
	 d4nuVQE218+uQEAStX9LjWJ0kYY6Ig5rRJ34dv8fvzQCs73nmbREcHW7JIIUUAYosVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YTDpLydy;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB43F606A31A
	for <linux-input@vger.kernel.org>; Sun, 27 Dec 2026 16:52:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB43F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YTDpLydy
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4f1579078b9so1519530f8f.1
        for <linux-input@vger.kernel.org>; Sun, 27 Dec 2026 08:52:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798390375; x=1798995175; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+0oSYuOI7AnPbstQtdGxRdyRqOLSgRxo+KuRumVdoqc=;
        b=YTDpLydykX9rByb/l7gvyrSB0LM+S6aH1cptraYsJkBAOeWTu61NFfge9USC0bzTht
         SbSOCdmVOKcVAUb4RT+IlDcWwtn8n8TcAodsvkkak+FpMUi8nHB/M7okSFfP4NkvLF7+
         2nn10U0BXsukyIzhvZdepigFrnQ3PZ3Z5NhgqFpybTKjrvRsqmM6J7E+05QFenPBtymj
         xaJ0GolL0yRsvkXkoioGUaU7HSU9vZd7eOrEw3KWXmvQTB4cAoEPsmu5fxTOBndt/FNa
         J2816TCPmJwTcPLF3QmdWY4YD938VyqBySBSrqh1puwGsUrqNcAC5y1+Un2M1ATmJgwX
         DLmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798390375; x=1798995175;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+0oSYuOI7AnPbstQtdGxRdyRqOLSgRxo+KuRumVdoqc=;
        b=zPKdfpWOFGMugAriIzylmVCA/xRxm9qsAdEI2JozCYIA7qjXB6i6kyihmOJ23HSfmo
         23BAZ+2OnMth9BTWw8UoZXe+SZ428qwumd1Sx0IwdG7xvqh7Z+GHXn5CFS1nfXnQdvF9
         C1/Q4Dq49D1DP0Ti1UquvZ6ArB4qCn6oqRxPouGMEaaYjn09+vYBy1rQp6OyPRi9OYcy
         1jTKXoaF9WygjnbBX8r+pfEj6T7ehKb7Yo4mZNpgEHYc6uG3ZXbs3LYna0eG1pJcf/Yi
         wfdFzgrkW8n9fgzPfBqdjqh6bUgsH8SL3b/Pu5pkhxqwVp5diS2Y9UPmWUnS2/YWXrxL
         a4OQ==
X-Gm-Message-State: AB4q+uE+1Lfw9Nkuit3pY2rTuqh/Zpx99JkRtE8qt7zdNr2ohfKznkZ4
	j7XLYw+dlWkr3P1315JzUfehOj0eP4IBc1rZj+g5sWBhRM/0nd0QdEteKIsnbF17
X-Gm-Gg: AZFdTZfU4pDZ2+2y0ZpHC6LRtdezPeDBchjicCRxciz3CbjBlwBspWpKB2Df6+crmp4
	CddcLMj2Lsxe6FSDl0pqNoqnk0cpUeLVrxihpizxWwB5IAl49x0T59AO98EWpcuOOjSVNbRaXB4
	OATdBcxTIonEl4S1QUWTGoDW7yPJQGzWabOAHYGBJ7z7MVoVnLMzVyvyCh8I3jGEtQwmJH2OUt8
	MudJRCe/8xEie4OvoonQkACLV28XJJEAM2TvqPXVY8KxZS+4IY+Y3EmmZMp7hFQkTwWTj2r09dq
	XaDSrY+uolr/hrFUb5o+RMR5XZUOfbsh5xNMwQQTQZDc4Gy2fnbIKOCzEtMXav67DVDjYARHO5F
	JIitRmDiK2HRwYTndzrzdOl8n86mzcitoOYN3WJo0YIlScUcAfFriI01QxotZWECjZYAyN2xe+6
	camjiIW21OHXt9x3rYPRYXDczYRmQDF+kqTOIDOixmx9+09jfU+dwK3yPy0qw4gqeenLsDoOhSz
	elcxh1SDvV1MDg5uxfAa5qbZWo4CV+oM+ArJwhC9d5hw8UMJy8QpJG+CElO+NCRGPLT8VZxCc/O
	96K84rKJMgIPrYcs5IO1LOJ0Sva0hkB+LxPKAW2hv1l1wc89LLz5frXopUYrpo+OrhSii8r3moR
	BPg==
X-Received: by 2002:a05:6000:240b:b0:4a6:b87:d799 with SMTP id ffacd0b85a97d-4f005e12b04mr29576223f8f.17.1798390375097;
        Sun, 27 Dec 2026 08:52:55 -0800 (PST)
Received: from cachyos-cypher.tail43b443.ts.net ([88.251.233.27])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm28282815f8f.29.2026.12.27.08.52.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 08:52:53 -0800 (PST)
From: Samet Kum <kumsamet@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org
Subject: [PATCH] HID: quirks: always poll the NuPhy WH80 receiver
Date: Sun, 27 Dec 2026 19:52:45 +0300
Message-ID: <20261227165245.271241-1-kumsamet@gmail.com>
X-Mailer: git-send-email 2.98.0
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

A key can keep repeating after release when using the NuPhy WH80
2.4 GHz receiver (19f5:8f01, bcdDevice 1.15). The receiver also
repeats configuration reports when an interrupt IN endpoint on
interface 02 is not polled.

With the hidraw node for interface 01 open, the receiver sent 6000
reports in six seconds, 5996 of them identical to the preceding
report in the same sample window. Opening interface 02 read-only
without reading or writing reduced this to 16 reports in three
seconds. The flood recurred after closing interface 02.

This is consistent with the receiver retrying a report until the
host polls both endpoints, potentially delaying key releases. Set
HID_QUIRK_ALWAYS_POLL so usbhid polls the receiver's interfaces
even when no userspace application has them open.

With the same quirk set via usbhid.quirks and no helper running,
interface 01 delivered three reports in nine seconds with no
adjacent duplicates. Typing was normal during follow-up.

Signed-off-by: Samet Kum <kumsamet@gmail.com>
---
Hardware testing used usbhid.quirks=0x19f5:0x8f01:0x00000400 on
7.4.0-6-cachyos. The patched kernel itself was booted in QEMU only.
A local test module compared hid_lookup_quirk() on both kernels.
Only the USB receiver gained the flag. Controls included the wired
WH80 (19f5:a011), Bluetooth and a Keychron receiver. The HID objects
also built with GCC and Clang (W=1).

The repeated reports were measured on the configuration interface.
After closing interface 02, interface 01 was quiet for nine seconds.
A later nine-second sample had 8998 reports, 8829 of which matched
the preceding report within a three-second window. No missed key
release was captured directly. Power use and suspend behavior have
not been measured.

AI assistance: Claude helped analyze receiver behavior and suggested
the kernel option. OpenAI Codex helped investigate the reports and
drafted the patch, commit message and local tests in response to a
request to upstream the tested workaround.

 drivers/hid/hid-ids.h    | 3 +++
 drivers/hid/hid-quirks.c | 2 ++
 2 files changed, 5 insertions(+)

diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index 9134e3ef7..2605be337 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -1190,6 +1190,9 @@
 #define USB_DEVICE_ID_NTRIG_TOUCH_SCREEN_18   0x0014
 #define USB_DEVICE_ID_NTRIG_DUOSENSE 0x1500
 
+#define USB_VENDOR_ID_NUPHY			0x19f5
+#define USB_DEVICE_ID_NUPHY_WH80_RECEIVER	0x8f01
+
 #define USB_VENDOR_ID_NVIDIA				0x0955
 #define USB_DEVICE_ID_NVIDIA_THUNDERSTRIKE_CONTROLLER	0x7214
 
diff --git a/drivers/hid/hid-quirks.c b/drivers/hid/hid-quirks.c
index 25ca41c89..1d3074aed 100644
--- a/drivers/hid/hid-quirks.c
+++ b/drivers/hid/hid-quirks.c
@@ -170,6 +170,8 @@ static const struct hid_device_id hid_quirks[] = {
 	{ HID_USB_DEVICE(USB_VENDOR_ID_NEXTWINDOW, USB_DEVICE_ID_NEXTWINDOW_TOUCHSCREEN), HID_QUIRK_MULTI_INPUT},
 	{ HID_USB_DEVICE(USB_VENDOR_ID_NOVATEK, USB_DEVICE_ID_NOVATEK_MOUSE), HID_QUIRK_NO_INIT_REPORTS },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_NTRIG, USB_DEVICE_ID_NTRIG_DUOSENSE), HID_QUIRK_NO_INIT_REPORTS },
+	{ HID_USB_DEVICE(USB_VENDOR_ID_NUPHY, USB_DEVICE_ID_NUPHY_WH80_RECEIVER),
+		HID_QUIRK_ALWAYS_POLL },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_PANTHERLORD, USB_DEVICE_ID_PANTHERLORD_TWIN_USB_JOYSTICK), HID_QUIRK_MULTI_INPUT | HID_QUIRK_SKIP_OUTPUT_REPORTS },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_PENMOUNT, USB_DEVICE_ID_PENMOUNT_1610), HID_QUIRK_NOGET },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_PENMOUNT, USB_DEVICE_ID_PENMOUNT_1640), HID_QUIRK_NOGET },

base-commit: 2bab49aaaa1c97aa7bb5a8ba8cbf80d2019981f1
