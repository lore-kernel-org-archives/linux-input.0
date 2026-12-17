Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517169;
	b=G1IB8QtW6o0wAu9chCaCCEPJckuAToOabxk1YhReiMGiXOZYfHGWorc6MIyUsZRnLefk
	 tFtSF1Tg/O6RV1R3L++S/qq6rI08pIF21I3Ok4o9h5BjYJYb55meBLrdvYqCoLAM9EkPa
	 2lpr1g/vx4r57E7D54ro+Z7aMmnZaVlMA7SGLlMK7OHgaUv5gd2jHzobBaDzBBs9mutUI
	 9L+CHGTLiyM4B2mWWNX5IAWFEWhztKZ/bhmCRqT984hXLN5jRZFPgQVjRnUBRYs8aaP0n
	 hFYV3D1p4vThBBU5LOZgKEFHSCQ2UgEckqv+7U4PlV2yvlpZOVh/MUvVNFX/6bolbVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=XC626ijmDwxW02jbNV7qend1DEFPEbRiwIiv6/6yY5w=;
	b=IzrzA2gZAVk5DfJanyBJf0GV13cTD/3GYnUqln3OrPvMpIBXgPxePmtQj/JmVcWXqvgu
	 apwzQJ2ZMUkJghAp7jG/MmbDDp7+7LOCNo5JemqNWK1fndtUM0qkUoLS2mTzBMsFr1pSQ
	 t2X5oYo6tjD7w2+8gmVoxmWtb2u03aavdgwehem49Ik1tiBW0F8lGu7JVONzPRm3Xwafx
	 r5d5CWfm4TJpvzQbA4sdfvqntK4hHEoE6gvJ2Yyt3GFMG+4cI2N35Vg2chtoiMz2gSM1o
	 n5I85DexH1t4f81Ig0lnoilULi4A4Dw8vWIkKhqBz1Rxl5hfaFO8ZwWYOnAqBxtC4UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PKmHrmoe;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87E1F606A31D
	for <linux-input@vger.kernel.org>; Thu, 17 Dec 2026 14:19:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87E1F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PKmHrmoe
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1bbf8d5afe9so393959c88.0
        for <linux-input@vger.kernel.org>; Thu, 17 Dec 2026 06:19:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797517168; x=1798121968; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XC626ijmDwxW02jbNV7qend1DEFPEbRiwIiv6/6yY5w=;
        b=PKmHrmoePiuJZSdjn6qpY8AnP6Pc5Tl8eWysC1N3GOWMQKQ+J2FbEGoeyC0G5xIMuF
         hUEGjF52gpMGKSSR9BxAUzw9HLG5cC2MJQUbBwYSXkzRZ+xaBS3Mhl1engjcBWagJfKg
         Rr5oV4KyEB94RFaJNDPPUTaaGFiIq9wpTQqmEWgnQ9/8sP8hSyb78waFTKW3oyGw9Z2L
         KdSMYywv2Aj6nF2KCmqokkSMz3+rq2F/Zz7ahZbjyjlxXByUgxJio5n58JUwrsr9nu0F
         qpoIC6Ec0ZR7wK6LpmjOpug5I7h+rHNOZkedh239n7toPTSN4+MSPAPsrklwOIjav5qW
         iw+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797517168; x=1798121968;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XC626ijmDwxW02jbNV7qend1DEFPEbRiwIiv6/6yY5w=;
        b=YrRnYqHq03NfU1+GOtFbLrtUZ8y5P/Fb9rrBaRkhDU229PGe40bmUZEwNobVEjWhO6
         p6UKjN2VzZ+aU5reWbEHGaXfZCdMYeXr3FU8HONFJy9Vw7bZcxwbMX7allT+4HAHI8ma
         EngBfdhSF7IMDO+YA3P4Msxy7eJijl3N4JAQN1ZiNM2bfSgCsz13OgUXCSDubwWWHKrw
         I73EseiHrfDbHGsHWBgT9ceIg52RX0m8vgJoqRhNVYRHazfBBnJG1ik6AZWZFtWg+V8Z
         ggiP29Dl1KP05cyawjMvaqp/iOSb8Xty0ENSeAAlcNtXNcxKEwgtTmCc/WDTfKP120Pu
         E4Ig==
X-Gm-Message-State: AB4q+uHfpQ3O0Bh93tu7Rq9X3nnpWkdDF6rUAkNegakBClLvVkARdkhs
	mtnZFOVbqfuC39cxIE6hL1nuI3pMbtvSadSOJAyglZKQjNEUpPz12Vih
X-Gm-Gg: AZFdTZcXVc618hEGuYM+5jIzH3YaHdsXvVqhy+9lPxu/hAs9d+Uy9AwWeR3AQxS+IVk
	TCmaysoZZ4hQv6je2X7Q04gg6Tfp5YHWJEGFS59N/MNfOoz0Couj+ZaW0o3oRnPYSrqj4j+PpMD
	QpJAjiR4Acvst9B4cFyEEFcJ9BTlX0ndKXTobxovWul/+0HJFIe5QWI91cMJgVrt57dCmgMgAW4
	ufY278o3JTlDt/IHDiJQx1nm27gIJ4LNYAXSNNUPfRC39sFUgPzZq99Avmu+safF1/yqf/PR07M
	zr41zZotW+cIr9ofcr6PO9ydizuKxid8/GX3ODy5eVyQ0TaZoTkXsE+160n6Bzwi23hYRzllmf1
	icqNNA1T2c48FktutOyQDaJCYWQfMSwJAQysX4DpjffjE5uzkO4rIWOocXQO17eZxgK7rbw7U5N
	dS2bA1CKLFyQDhqs3jmok217MJUs6dia21/lUSoqr3RlYGC2pyXGj5RHAIcncqlTFhM6AErSTte
	Xbj2U510y1VETQTRtyAaSuaeC9ihomuCDlRrCVwxy9AnKLOsqE0Njvp15MpgnDxtwnte2KnsBJO
	1fuwfTsn8nwiHB9B+N9pQ6JZuqj3W3/WG7FVb4+GNZSyj5HlAI45jhJlHoU=
X-Received: by 2002:a05:7023:c9d2:20b0:1b7:7b48:31b6 with SMTP id a92af1059eb24-1bc0c4e658emr1776055c88.31.1797517167674;
        Thu, 17 Dec 2026 06:19:27 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b93sm18051671c88.5.2026.12.17.06.19.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:19:27 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: =?UTF-8?q?Tomasz=20Paku=C5=82a?= <tomasz.pakula.oficjalny@gmail.com>,
	Oleg Makarenko <oleg@makarenk.ooo>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>
Subject: [PATCH] HID: universal-pidff: reject non-USB HID devices
Date: Thu, 17 Dec 2026 22:19:19 +0800
Message-Id: <20261217141919.3926208-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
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

A /dev/uhid device advertising BUS_USB can match universal_pidff_devices[]
and bind hid-pidff without being backed by usbhid.

hid-pidff relies on usbhid's non-sleeping ll_driver->request callback when
pidff_playback() is called under spin_lock_irq(&dev->event_lock). With
uhid, ll_driver->request is NULL and hid_hw_request() falls back to
__hid_request() -> uhid_hid_raw_request(), which sleeps in atomic context:

  BUG: scheduling while atomic: repro_uhid_pidf/93/0x00000002
  Call Trace:
   __schedule_bug+0x58/0x70
   schedule_timeout+0x7a/0x110
   __uhid_report_queue_and_wait+0x152/0x1c0
   uhid_hid_raw_request+0xcd/0x280
   __hid_request+0xbd/0x140
   pidff_playback+0x71/0xb0 [usbhid]
   erase_effect+0x77/0xf0
   input_ff_erase+0x41/0x60

Reject non-USB devices with -EINVAL in universal_pidff_probe() and
hid_pidff_init_with_quirks().

Fixes: f06bf8d94fff ("HID: Add hid-universal-pidff driver and supported device ids")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
 drivers/hid/hid-universal-pidff.c | 3 +++
 drivers/hid/usbhid/hid-pidff.c    | 3 +++
 2 files changed, 6 insertions(+)

diff --git a/drivers/hid/hid-universal-pidff.c b/drivers/hid/hid-universal-pidff.c
index f1854cfe42d0d9..c471a693b0dc66 100644
--- a/drivers/hid/hid-universal-pidff.c
+++ b/drivers/hid/hid-universal-pidff.c
@@ -60,6 +60,9 @@ static int universal_pidff_probe(struct hid_device *hdev,
 {
 	int i, error;
 
+	if (!hid_is_usb(hdev))
+		return -EINVAL;
+
 	error = hid_parse(hdev);
 	if (error) {
 		hid_err(hdev, "HID parse failed\n");
diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index 22951b7ecd174b..dab02a7c6a790d 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -1545,6 +1545,9 @@ int hid_pidff_init_with_quirks(struct hid_device *hid, u32 initial_quirks)
 	int max_effects;
 	int error;
 
+	if (!hid_is_usb(hid))
+		return -EINVAL;
+
 	if (list_empty(&hid->inputs)) {
 		hid_err(hid, "no inputs found\n");
 		return -ENODEV;
-- 
2.34.1


