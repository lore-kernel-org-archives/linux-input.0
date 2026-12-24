Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798098938;
	b=C/TnPbR9CwZBb4Ijg11Xln/5TmPJk02l0XtVXLwQ73ZgWJhrQeDTSkdnF1U7t7vYt2TB
	 dSJ4Kc9CG0D2HxxtwDP8P/IOPApCxdnIxb5LiAEhKXjaDG+Ot8OFeORURcSn6C9o7RWeY
	 MCg3d0kJeKxWx74T228nTKPsybsGtt0AcR8XnLpD+GbTi81MOJyJl9BCz4rS4LA3nFtCB
	 GacR7C/Z6zy5vQh59zkqTKY/y+90k1d8ROzLaKqHPn5N7XTg80eCajR/4aGeAxrENCwxL
	 dQOrLoHpdMSLTNXUDOxYQ4ztT5VBkQTINvj48q1vbgRTMdl5aIbIEG3fFHkqdmG5rDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798098938;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lHM6N3t9rbEBZwNGMu8XhVsypyMQQpzPVmlQ8SXFJl4=;
	b=GTiQV1hLD1K/fI/4M2AmK4XvIr3bNCN3GXMFoz3/D4lcW4RGKqXqlnncK0d7IStV4rQx
	 Nx1PSydeDaI94Ayuz/fGl8mq5wBk8dmhZIFq6v67+y4f1WSHfE4hvAge4QO3z1jWOBBOf
	 EFp/UdEW6P4i2mUAVt3m50b11Zs9QINUGyJOJ8PL248cEKbCObB/ekJhjxjFJ2epuFRu0
	 ZrAez60VClgIZ0q9F1ab8wQ4Ng6BWDO7P5TIkb/fam6ZNuSoMsOomf8PNXzReCjKp1LDJ
	 y2Tnp6DmS6uiIsGYwh26JmAf/HpN+mgeg1RcK+0oLyAPfUb2qM6pixRGYWLER7xcYjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ovjGMHRv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4483C606A337;
	Thu, 24 Dec 2026 07:55:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ovjGMHRv
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798098938;
	b=DexAhVm7c0ILp0xknB+115Rn6H0/AkypoSsnf9U+YAMNuAHPvDkmaVdWcmb5kKPctaem
	 YhnusIkNG2eWj3nxEgQ9FjEIsGdEzOfRay1amaXKEK70FTdqHB2gLTpIqsnlYS/imR9Ra
	 2OLjXxCm5CPNzwqPGjXaDtDzogO9jmWAciuwbe3x8sPXGmo0pW4S42HRoVpdviZZiRKUM
	 orBwi2BnG3qfzhaz/XC5aCHx51t/jcUo4hK20AWQL9rZCAi6l0EwQSGR3U+MxlKUqSIO1
	 3kYUfl04ercI6R8cj8vzIw0egn1U+42ztqF5VLdqun98+EOiSeK9Pg1L4xUk7qY2ciA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798098938;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lHM6N3t9rbEBZwNGMu8XhVsypyMQQpzPVmlQ8SXFJl4=;
	b=ZvZOnjMHYjsPxqhRIOuNv3nXKf/SH/rvPejqJTKFHm3iryuQFBHRP19eOL1aWMg+fwFd
	 TMnhllH4sDoW9YLjw1l1c1PJ7b5YMf4x2Q9yyINfdxzV+EE5L/6BKWGRFFWrScXzH6BY7
	 LdfyxnU/wMaSnOZzOia/REBG1vH2Jvy8hSAx+8uU7VlMZfWxyZllDE3bYtkoMXl3xdrB2
	 NcYVL8yhWW6CMSyWVrWjsIvKEtomwlTHMGH0fC2+7u8ZdAHADRx15RCqK7MXy76BuUGLR
	 WHsYetQWmCaM59zshYsaff6RY1wphz9xxM4TAxBd2L9bny38JLUx+BM3GMIMthYu3kg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8774F1F000DA;
	Thu, 24 Dec 2026 07:55:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798098938;
	bh=lHM6N3t9rbEBZwNGMu8XhVsypyMQQpzPVmlQ8SXFJl4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ovjGMHRv1TetsdbnQf9cZWJHQWqSInia2c7XxZSiRRspM7sFmWp73/V2GdgeWARp5
	 O65vwlNobvkqJ5fxG+9ESV6ay316dumOczOxI8JfMg3JngtnBd5sjtZ79WCuNfNrRl
	 DmTtCA2E3Vlmw4ejcQLrhWiK9Nsjxz6Umt9hTK9b1KXdowe8+07Okn7JgvNztxt5ho
	 fIJV9/xiMO+dUafGk0QbC6Dkm2wOUupk+dDpS/nzaxCCUAGIG6ghTrt/XUg9dM/xR6
	 fcscH5HEWQsrI48tqihIKan11tlNPXuya5th5C+rCa8SY9FmsjNvlu7SEor8e+vMKX
	 uyiNMqhcdybuw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0F45157408;
	Thu, 24 Dec 2026 07:55:37 +0000 (UTC)
From: Peter Favrholdt via B4 Relay <devnull+linux.how.dk@kernel.org>
Date: Thu, 24 Dec 2026 08:55:36 +0100
Subject: [PATCH 1/2] HID: recognize Win8 PTPHQA certification blob on
 Digitizers usage page
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261224-hid-win8-ptphqa-digitizer-page-v1-1-7b188e5f0fb5@how.dk>
References: <20261224-hid-win8-ptphqa-digitizer-page-v1-0-7b188e5f0fb5@how.dk>
In-Reply-To: <20261224-hid-win8-ptphqa-digitizer-page-v1-0-7b188e5f0fb5@how.dk>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Henrik Rydberg <rydberg@bitmath.org>, Shuah Khan <shuah@kernel.org>
Cc: linux-input@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Peter Favrholdt <linux@how.dk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798098936; l=2963;
 i=linux@how.dk; s=20261224; h=from:subject:message-id;
 bh=t+bsnI+PaT8Ali/vc8LD1Q0wJ8MN83usjvbDVDPUGFs=;
 b=F8afEPxYgEM32+1hm8XjKo+G3YSQ5kmOLVmIub3MYlJjhnX+klYGpRIvblOaaUEOwZSNFKr1u
 CUFGs3JnbREBvBJcPVtwlm6mxFXVrPClRtxhxZqXU/smxaIKwEYeblJ
X-Developer-Key: i=linux@how.dk; a=ed25519;
 pk=cbkfs6tFdODedO7bUx/BY9J8nSjRKU9ajNzIcwblsC8=
X-Endpoint-Received: by B4 Relay for linux@how.dk/20261224 with
 auth_id=1987
X-Original-From: Peter Favrholdt <linux@how.dk>
Reply-To: linux@how.dk
Content-Transfer-Encoding: 7bit

From: Peter Favrholdt <linux@how.dk>

Some Windows Precision Touchpads, such as the Elan/Wacom WACF2205
(04F3:3355) ForcePad used in Lenovo Yoga Pro Gen 11 laptops (both
Yoga Pro 9 15N1X11 and Yoga Pro 7a 15ASH11), declare their 256-byte
PTPHQA certification blob feature report (Report ID 0x06, usage 0xc5,
8-bit x 256) without switching back from Usage Page 0x000d (Digitizers)
to vendor page 0xff00:

  FEATURE(6)[FEATURE]
    Field(0)
      Application(Digitizers.TouchPad)
      Usage(256)
        Digitizers.00c5

Because hid_scan_feature_usage() only checks for 0xff0000c5, these
devices are classified as HID_GROUP_MULTITOUCH instead of
HID_GROUP_MULTITOUCH_WIN_8 and fall back to MT_CLS_DEFAULT in
hid-multitouch. That breaks hardware palm rejection (MT_QUIRK_CONFIDENCE /
ABS_MT_TOOL_TYPE is omitted), disables Win8 PTP quirks, forces
HID_QUIRK_MULTI_INPUT, and drops integrated stylus collections
(such as the Yoga Pen Gen 2 on Report ID 0x12, Application
HID_DG_DIGITIZER / Physical HID_DG_STYLUS) because export_all_inputs
remains false.

Usage 0x00c5 on the Digitizers page (0x000d) is reserved in the USB HID
Usage Tables, and a 256-byte 8-bit Feature report on a multitouch device
unambiguously identifies the Windows 8+ certification blob. Recognize
0x000d00c5 alongside 0xff0000c5 in hid_scan_feature_usage() and fetch it
once in mt_feature_mapping().

Link: https://github.com/linuxwacom/input-wacom/issues/519
Signed-off-by: Peter Favrholdt <linux@how.dk>
---
 drivers/hid/hid-core.c       | 9 ++++++++-
 drivers/hid/hid-multitouch.c | 1 +
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/hid/hid-core.c b/drivers/hid/hid-core.c
index 32b3c11a7c..5dfcf77d50 100644
--- a/drivers/hid/hid-core.c
+++ b/drivers/hid/hid-core.c
@@ -851,7 +851,14 @@ static void hid_scan_input_usage(struct hid_parser *parser, u32 usage)
 
 static void hid_scan_feature_usage(struct hid_parser *parser, u32 usage)
 {
-	if (usage == 0xff0000c5 && parser->global.report_count == 256 &&
+	/*
+	 * Windows 8+ Precision Touchpads declare a 256-byte THQA/PTPHQA
+	 * certification blob using usage 0xc5 on vendor page 0xff00, though
+	 * some devices (such as the Elan/Wacom WACF2205 04F3:3355 ForcePad)
+	 * leave usage page 0x000d (Digitizers) active for that same blob.
+	 */
+	if ((usage == 0xff0000c5 || usage == 0x000d00c5) &&
+	    parser->global.report_count == 256 &&
 	    parser->global.report_size == 8)
 		parser->scan_flags |= HID_SCAN_FLAG_MT_WIN_8;
 
diff --git a/drivers/hid/hid-multitouch.c b/drivers/hid/hid-multitouch.c
index 9587465c1d..3dc0d393ef 100644
--- a/drivers/hid/hid-multitouch.c
+++ b/drivers/hid/hid-multitouch.c
@@ -611,6 +611,7 @@ static void mt_feature_mapping(struct hid_device *hdev,
 
 		break;
 	case 0xff0000c5:
+	case 0x000d00c5:
 		/* Retrieve the Win8 blob once to enable some devices */
 		if (usage->usage_index == 0)
 			mt_get_feature(hdev, field->report);

-- 
2.55.0


