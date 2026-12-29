Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798573823;
	b=grAuCbakUYen+4+L8AgmaTl7HpDrdsUu4kcI1mkRON+8L+BRcZFFec2NZPCSJy0OVCmO
	 Qk7fABGLOwFY8YPZm35EZZEwZH/IxUWhhz2Ke9fxlTe55YUPL0Utq6083QNmwHL0xyVLi
	 283LnbX3LMx7yrw2pfSjpwvcZAi2NuGBA7pOp6NKo3ZyKOwzGkVtOltWxME+xPqoJavUx
	 4VtGVuhC2bQGDVEJgxuIVuX9CgR86ZQs+iL+aMW5sFjfphM8UDwmGotrxfYU+mUwQRYrn
	 ihzK5ijWCbqoK8qZvinj3sfbEuKJqDAKoDEFB7LujNtoVfJdPMKNA0Ywxap6JaJ1neg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798573823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=+G/UV+rTXSNl5DlDvxaZf6LmaTbuuhWbwfj58qwiwgM=;
	b=AVnTz/fIP2hQBC5GOU/0ebTh6uLkBXpPqZP2BzW8T01Lh7yjlH5vhqntIdzxs8QXft3h
	 XA9a1wnAQrdtqAE5l47xkJUb+OUEMQk/nWQ/GBREDmxGAMPOX93IWDXulhouhSLiaamzL
	 yHPwhcUBOwL+Z5+Jplv7uluHxeMhNblSi+crdJRJaDEUDMMzISiO4o0em8/fIVkhLyBI2
	 Y+4tXWmY9sA2jd0IpgvXQsQxcU+N6bmiA73JLVc7i1ZFTT5VN8xdPFhNwE38g+wesNuQd
	 Ziul0MXaOJFONeMTvtTjPTQDnTxLIrmK9KNci2BMBGdt1pFEU/NmPSBvMyoAwJCyJ+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=srC9KpjO;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90853606A31F
	for <linux-input@vger.kernel.org>; Tue, 29 Dec 2026 19:50:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90853606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=srC9KpjO
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-94b098d8ce5so520223385a.3
        for <linux-input@vger.kernel.org>; Tue, 29 Dec 2026 11:50:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798573822; x=1799178622; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+G/UV+rTXSNl5DlDvxaZf6LmaTbuuhWbwfj58qwiwgM=;
        b=srC9KpjOJu6C+EKqdIreRQHs4ZFq2TNZr/UGWrZFwsV3gp0ijz+2Jy9rRwEU9DVzh8
         vkX3Iz10THEmsLEd0vRfhT9ehN/9eODC3AQ+j34weo64srS0N7dqWPgnxI9sFJBFNrHH
         qEWUvM/MnsL4QabTeWn0NimWxZhfEr24GTr5XiCvj5ON8HSJzmaQUdRdB2oXIZwHP9Cy
         S+stGWhzXmQq66ojApIpWoKIkKZErcxHq+mSBrTc3wR2fi58CYIc9Z7LJDB2e0SDesRn
         zpx5mjkvWiwKZ9W4lvfZnL9U2XQRrg7g9z9hjeZnt5kUCtIC6+QK2eOoQJnWt/63zfyU
         Oh5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798573822; x=1799178622;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+G/UV+rTXSNl5DlDvxaZf6LmaTbuuhWbwfj58qwiwgM=;
        b=y08RYSej13McG5q/n7CYqjqSHNQqdT69ESEftpFOFAs9iYblle1Yk0D9G0t7n46sMM
         5l2T4PXeaHI/2c1HX71j6Toto5uAZTz6Jj39mF5kOiT8aZ5AE1Mt/EyVyj32kcRid85v
         0UtLv9NoeG/q7n3s85EAmb3FOh9cGlS5iFK5X5v7Hi/p9NRVN3z+/MiZ1CjSabG6Tn9i
         SiSh5QFROIkeTkjXUzc0CADIX7GaCAz18rX/ZgavHVAv0AOD2WoPpjlYmRv2JC68jjr4
         w+oq6x3a/9tEezrSe3goKF33nzx8Ljdzsl3XdP8Cyy+glib0EOElocWga8QiEa6q4TVd
         Cjmg==
X-Gm-Message-State: AB4q+uF2b+BinN2J0Or1w5oUxQQ4YPv6urcXQp1vPdWRmtNF8koALGP0
	oG3xx1WVMEzmVkUaYWtS36cFiEz+07lTDvLnHYRA72012JGXI+pZt8W+
X-Gm-Gg: AZFdTZcoXHcNtVlSrKaRReTMZyB+Xa8hXeQPktNMoC8y/RD0VEpSwlxHB4rpeYfAZvt
	pSm6TiFKVVDN3SDd1l1U0hU4sHr1waZ1sYaGDVrVw1SMk3RTDRQ3yT5sIWtjv1Ca3mS6QAXXxr2
	D9tPM4ZwRxDlfRoMRYd62EFkHJqdPHRH2cZU4cAddE+w/CA3S9CqAwkltjY1hzkuTZTtuoqMW5I
	SzUMVVtKQtngexu4M019JiiPDorCQEVrSH8ZTjQOvFPIjjHswZrDWnvbhOT+nYwq5sgG/oiiFbE
	UMDYrs6AbFWydDSq62Uon+4JeZmzL+XRNJNrx/NrFZelXv2A1vi0zFqjWDhqoqHab6rSRfT9i7Q
	HIRjfVjQl4FrDL5nzy72/bcrYT1xAzGFtiUeHtRxWrRk69PbKJqcPa2+xDKyPTe+OX7KwHBGms/
	EYQ/XLBBBX0tM75u5KmbZrQwzI+9vkFSwEMbe7jyNKixJn90f9fIvUzdUkaj1Bk+minls1WkRh5
	7TDlG4AuWO4h0QUd6sCjF9WuHIBhDIlaB/8CcWtDsXpEu4ZF0jvL2BJV62l5pSkFkyN/itSqX4n
	nxF07dqFwkoXWOSuVMk8KfVugoxHn1C5ad1FtDrtno+yq+mTQ4pF6YSN+Q0A7u3Ww/DfDT4L
X-Received: by 2002:a05:620a:1a15:b0:956:d22b:e18e with SMTP id af79cd13be357-956d22be273mr4020859385a.53.1798573822535;
        Tue, 29 Dec 2026 11:50:22 -0800 (PST)
Received: from fedora ([2600:4040:9a40:3e00:185a:736a:c3fd:d122])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dc34be93sm2371787085a.2.2026.12.29.11.50.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:50:22 -0800 (PST)
From: Justin Liu <liujustin604@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	Justin Liu <liujustin604@gmail.com>
Subject: [PATCH] HID: asus: Fix airplane mode key on the TUF Gaming A14 FA401WV
Date: Tue, 29 Dec 2026 14:50:11 -0500
Message-ID: <20261229195011.174999-1-liujustin604@gmail.com>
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

The ITE5570 which is present on the FA401WV sends 08 00 on each
airplane mode key press and no release. The relative button value
is always zero, so hid-input never reports a KEY_RFKILL press.

Instead, set the button bit so hid-input generates a press and release.
For now, the fix is limited to the FA401WV since it's untested
on other devices.

Signed-off-by: Justin Liu <liujustin604@gmail.com>
---
I tested this on an FA401WV (BIOS 324). All eight captured reports
changed from 08 00 to 08 01. evtest showed one KEY_RFKILL press
and release per key press.

In QEMU, replaying the eight reports via UHID produced eight press
and release pairs on a simulated FA401WV. The original driver and the
patched driver on a different simulated board produced no key events.

I used OpenAI Codex to help write the hid-asus change and run the 
replay tests.

 drivers/hid/hid-asus.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
index e41874df5400..0fd1b8b0e87a 100644
--- a/drivers/hid/hid-asus.c
+++ b/drivers/hid/hid-asus.c
@@ -104,6 +104,7 @@ MODULE_DESCRIPTION("Asus HID Keyboard and TouchPad");
 #define QUIRK_HID_FN_LOCK		BIT(14)
 #define QUIRK_FILTER_CAMERA_COMPANION	BIT(15)
 #define QUIRK_ZENBOOK_DUO_KEYBOARD	BIT(16)
+#define QUIRK_FIX_RFKILL_BUTTON		BIT(17)
 
 #define I2C_KEYBOARD_QUIRKS			(QUIRK_FIX_NOTEBOOK_REPORT | \
 						 QUIRK_NO_INIT_REPORTS | \
@@ -626,6 +627,17 @@ static int asus_raw_event(struct hid_device *hdev,
 	    report->id == FEATURE_KBD_REPORT_ID && size >= 3 && data[1] == 0x85)
 		memset(&data[2], 0, size - 2);
 
+	/*
+	 * The TUF Gaming A14 FA401WV sends 08 00 on each airplane mode
+	 * key press and no release. A nonzero relative button value lets
+	 * hid-input report the press and synthesize the release.
+	 */
+	if (drvdata->quirks & QUIRK_FIX_RFKILL_BUTTON &&
+	    report->type == HID_INPUT_REPORT &&
+	    report->application == HID_GD_WIRELESS_RADIO_CTLS &&
+	    report->id == 0x08 && size == 2 && data[1] == 0)
+		data[1] = 1;
+
 	return 0;
 }
 
@@ -1602,6 +1614,11 @@ static int asus_probe(struct hid_device *hdev, const struct hid_device_id *id)
 
 	drvdata->quirks = id->driver_data;
 
+	if (hdev->bus == BUS_I2C &&
+	    hdev->product == USB_DEVICE_ID_ASUSTEK_ROG_NKEY_KEYBOARD2 &&
+	    dmi_match(DMI_BOARD_NAME, "FA401WV"))
+		drvdata->quirks |= QUIRK_FIX_RFKILL_BUTTON;
+
 	/*
 	 * T90CHI's keyboard dock returns same ID values as T100CHI's dock.
 	 * Thus, identify T90CHI dock with product name string.

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.98.0

