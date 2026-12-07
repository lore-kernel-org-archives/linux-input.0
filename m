Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796627947;
	b=xD0UtYrZhSHVaCKTSEP0IYvXV5e5dsVy5nMOQUzjtBKiIXHuXr4M32m1FsLm0eJeCwRc
	 MZU9xOssUmyag81eFQ+cXmoCOpJS7tHnFVVs+wrxNwTVJLEhKRg7ZTRc2cGs9aSltKLq3
	 NJRWxC0jI2gRBQrflpHQIhxmA5XNpT5PaBr2LdXqw6jbJ4R20rg7QPlEQ07hManU3zpo/
	 W0pG9bph1XiVx/4w9L2S9751fCQ69g9Kd0WtwYw5OWSuvSUXDJxjFkspqe5iCrf8CkXlO
	 +M/MqldwHCVeqddZbxgm7R9/Fk8hT/FaNkpoeSsVLp8EnlXIsMl6mPBLkCWV1igAC4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796627947;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received;
	bh=ZhK4Cn/sV8oAm2z+j4lX1qz6ieHnoDapIOe5oetYXqA=;
	b=Va46o9IBJ5MzNqooUt3BOtfBf7E4CWuv3fcDGRS8HCGTJZXBwAKfFeBJLEWBIX/ae2Cc
	 yOF5Xw3rW/RuFWF3P2yj59rHnuEBxvLiMCelyj4EdF9JY6t2+cp8bNcxjx1n8sJ25Bd0I
	 01lOPSn8AXv8cvcpbU4VMYqn6S6+MCC1dsuJ7W5qOAHpQ09uWysPOfQMn3BoFuZVvNvKZ
	 bNn8yCV1715nZYezqoQ9QLajb1gK8ktpl0KPit/GD3FMpPJOjKuB9WOuTu2JQVvzTTDXP
	 zR+GQKiiP/soCiv0/WvdKC7V3hnCRZejLanTYlnfsZRVwF5uKIt7VnPLYYWuTypsFqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=fTCInwIO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67A3B606A31F
	for <linux-input@vger.kernel.org>; Mon,  7 Dec 2026 07:19:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=fTCInwIO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796627947;
	b=x6Y6qlVTRkCvCP/WpWVjNI/syLZw6cRxThL3HIFW/V5Y/gy3uGDMTr4JCe7h77G0LYRb
	 p7eC4hOhjsi7F5AReFBfhbxzz62otpUxgrmAkZjiuRsEFvSrYSSCqC/364zXP1Tgh98S4
	 Ef7R/mCQvslQQYHCcqD1CnEVy4eTtVqQipWw4L01YpZndVsd2WdOnVyCdy4qVsGGrK7r1
	 +tb/lEti1BOq5lSGt56TBxmdwK6ZILqomEta02QNO3jScV7Oi8FEdx51tCyWCNewSzHbc
	 Vi7IGmRLi8VzbIXDm6NZAUIkhm59+gOfjX3da+ALG84tUVlCUuk2oBdIrtoCm3HEdGg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796627947;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received;
	bh=ZhK4Cn/sV8oAm2z+j4lX1qz6ieHnoDapIOe5oetYXqA=;
	b=qiCnJsExv+t1MSKC4JtFTWHjT0HSkn5YkXnjCe4fgHhW5EalqA+N24z+4lgO2+fsvGlP
	 YVw2/MpAwOMhdp2NY8v/Tq+Zp8Zh1pkRfiaueprbSL76oP16uGq2PTLWf82S8Ah3RDV2k
	 Hx7qzLx8ftYeD+FDbndcdgxzCZ+IiYk11K/EbjyrVZSL852mdIflIV+Gnuqy/axawp6dh
	 7pXIJ6i0XDl/q8Vf3ed77UKOjj69jCc726Qmwxz/Y0DOGQoTs6hX5cxcFhhOOmo1RGN04
	 K41xBIUePXDSe/+nURl+cpETGyccQrbZvxn8Kbrs/+mpMrnV8pRXbXYi/NzGqk8L+kQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A09221F00936;
	Mon,  7 Dec 2026 07:19:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.dev; s=korg;
	t=1796627947; bh=ZhK4Cn/sV8oAm2z+j4lX1qz6ieHnoDapIOe5oetYXqA=;
	h=From:Date:Subject:To:Cc;
	b=fTCInwIOdaEEFS5x9MCYz1sN0xUN9YFt5VrBSxkLe60R6kutFy5zvFYvU0LwsOUOI
	 t79WJFv4fpU+AYRP1DmVxG3dY+S+PiI3YurhtGwwX3PRm2ZnkazoCJEV6IK3UrbMz6
	 lDJ1NGXVfRn+PheGcHf6/3Rgwc7/ZONGgsC40OnI=
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EF56950B58;
	Mon,  7 Dec 2026 07:19:05 +0000 (UTC)
From: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
Date: Mon, 07 Dec 2026 15:18:46 +0800
Subject: [PATCH] Input: atkbd - skip deactivate for HONOR XWC-P's internal
 keyboard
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261207-honor-v1-1-bec5533ede5d@linux.dev>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwNz3Yz8vPwi3VSLFENjYzNDAzNTYyWg2oKi1LTMCrA50bEQfnFpUlZ
 qcglIs1JtLQB4Nmf1aQAAAA==
X-Change-ID: 20261207-honor-e8d133610653
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Hans de Goede <hansg@kernel.org>
Cc: linux-input@vger.kernel.org, Rey Sky <2649730335git@gmail.com>, 
 stable@kernel.org, Cryolitia PukNgae <cryolitia.pukngae@linux.dev>, 
 zhanjun@uniontech.com, Mingcong Bai <jeffbai@aosc.io>, 
 Kexy Biscuit <kexybiscuit@aosc.io>, kernel@uniontech.com
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796627936; l=2030;
 i=cryolitia.pukngae@linux.dev; s=20260401; h=from:subject:message-id;
 bh=Bu15Ey1P+G/lMOEVGQRNBBlsSuX3wzt4WgYKoEhRJ+s=;
 b=4Rh4befxYYOAp07IM4c3T1W5FOms0tiCfcGp0dt2rANZUxPYA/h16mvx99gcBQyFqCz2MwDYt
 UMD9AobV4ZIBiUrK3+txsZgP8ez0m5K28q84JRtBUW3CYDL3sPZZJyF
X-Developer-Key: i=cryolitia.pukngae@linux.dev; a=ed25519;
 pk=kF6wBkp7j9167keuk8Q9RvPgMRPuHlJztbLy0vbJ3K0=
X-Endpoint-Received: by B4 Relay for cryolitia.pukngae@linux.dev/20260401
 with auth_id=712

After commit 9cf6e24c9fbf17e52de9fff07f12be7565ea6d61 ("Input: atkbd -
do not skip atkbd_deactivate() when skipping ATKBD_CMD_GETID"), HONOR
XWC-P, aka HONOR MagicBook 16 2026's internal keyboard stops
working. Adding the atkbd_deactivate_fixup quirk fixes it.

DMI: HONOR XWC-P/XWC-P-PCB, BIOS 1.09 03/19/2026

Fixes: 9cf6e24c9fbf17e52de9fff07f12be7565ea6d61 ("Input: atkbd - do not skip atkbd_deactivate() when skipping ATKBD_CMD_GETID")
Tested-by: Rey Sky <2649730335git@gmail.com>
Cc: stable@kernel.org
Signed-off-by: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
---
We have encountered the same issue across a vast number of HONOR-manufactured laptops—in fact, it appears to affect their entire product lineup (we have yet to find a single model that does not require this quirk). As it stands, the keyboards on these devices do not work out-of-the-box with the kernel. Should we consider applying this quirk to the entire HONOR brand, rather than waiting for individual user reports and adding them one by one?

Cc: zhanjun@uniontech.com
Cc: Mingcong Bai <jeffbai@aosc.io>
Cc: Kexy Biscuit <kexybiscuit@aosc.io>
Cc: kernel@uniontech.com
---
 drivers/input/keyboard/atkbd.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/input/keyboard/atkbd.c b/drivers/input/keyboard/atkbd.c
index 019cfa8553f9..9e77abcf6031 100644
--- a/drivers/input/keyboard/atkbd.c
+++ b/drivers/input/keyboard/atkbd.c
@@ -1919,6 +1919,14 @@ static const struct dmi_system_id atkbd_dmi_quirk_table[] __initconst = {
 		},
 		.callback = atkbd_deactivate_fixup,
 	},
+	{
+		/* HONOR MagicBook Pro 16 2026 */
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "HONOR"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "XWC-P"),
+		},
+		.callback = atkbd_deactivate_fixup,
+	},
 	{
 		/* HONOR MagicBook Pro 14 2026 */
 		.matches = {

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261207-honor-e8d133610653

Best regards,
--  
Cryolitia PukNgae <cryolitia.pukngae@linux.dev>


