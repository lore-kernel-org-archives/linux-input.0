Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796701638;
	b=hg4LgKeiR/5/t/DbLLWnGYBGSI9CcynxeXwGt1tmmUMgD0SK4xfIzNuNVqF8IgQZw+7N
	 RL0PbQxRMN82R3quzNPLDLjWOaUw3ScMXilJ43LacrZ2LCZUlPk/AzdVacyfmHlxSvH/V
	 PhLT/UxHexovV6Xt+tGbVah9uAokoNRE4L2BZhCbJkpnLd9Gy/gZ2e4PFE3Y4dvkzowz6
	 8CqDGsz4jdvysycU5F5Etv7Mzx2hBqnep/BnmXKVA4U8eCxPQ90w6MDMHPskwixIWeRzl
	 73FjeeWJJ6a1BkL8Qf/nqwYocJpIR7hszitu84GAG/klcsz8kG7idrj61yvt4x3xB+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701638;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received;
	bh=IOxIR9LAih2PjDuE/Ls183nUoIuD5v/AKqFm0u6vY1g=;
	b=uVFp9wL6bj21SUCnJkIcltC/bPBpsnW+qPzdZnVOnjudhaQGJL05T3p1yKu3uVeAqNMt
	 t4+0ig9lzBt1jxHKlUnxlUgeyMoU0lNs3Tf8wYN8AptaaBXrE5INMElR7AzHjBIRUHOb9
	 yZfMJAnIXkVTDvpkGbeDsVc6/xgJZCWf0FqP4iiD2+8f0h6L6bsznqIhjEaOxtZWUXWnv
	 f+Ie0AFEFdEn02wP5AAcDt8kFJg8kcnwbE153guqSrO5ZmTxlaZxgifXx5Dk9F0Sqw3xK
	 F5xR52o6fXSsxetbPfAvzVAD+oOYKXiWRBEV/D0UbH7/heFf9G2F3L74hNAj1Z5FtWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=VvBWHADt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8BEC606A32D
	for <linux-input@vger.kernel.org>; Tue,  8 Dec 2026 03:47:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=VvBWHADt
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796701638;
	b=bu8d5VMH7mGSenmmj3rWDI10b2giyDBEQvrKFSKPaPIR6L+GQdOUOYg7v+eN82BDEetM
	 gPXU4GPjGqaA3zO5iYVCWhcLGjQeAKTZVQEUc4DcPpZc/I+CVsbhcDp4SsIS5O8mwoy84
	 Uchq0zg2FF7q/G9l6EPYGnLOLT6xF65Jt0yEqKyr28sYi/Vdc/c8JQjxuIrs/Z4qeo/l5
	 K01RK+vX2RIEqbUgTl7rBwoq/ls3JZJKy8w6pgmQv3uF8j1Y9C2QAsYkEDrvy6W5y7dHc
	 bQZBvQlAF+Yzo7BlU0NqV+obIBg7h29OxeE4pjRB5OVxRjL1qpgeERyhECGIAD/49jQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796701638;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received;
	bh=IOxIR9LAih2PjDuE/Ls183nUoIuD5v/AKqFm0u6vY1g=;
	b=HMZnHI8YLelNlHODwLbromvpu5AZm5oj2BtU6U/f+PUr+dabcFRkDJ74MdvGQnCdGiNj
	 8fErj/QcELSLjdN3p4mYanRCrSvNgDyqAUWJNvG/yT9UjAinR0XM2CkTHPaSxLpWUUFkM
	 CDwevMSp2rYYB4IVDF7vMgETSfJF0Ej4RTEqq+7Rws87WsfJfYiD080Y/IirT2TTVW7PQ
	 skZTftN2RLVJdvVI90bZeYspm5ppze9pF1GoAJ3ai8ApXTt4qjYh6tRn6inK+WZBdja67
	 3m83bW6XGo+9DmNuz6TnvaRF2UlnVy6WOcxVxJbyw4dHjm0kLBbb563QcAvfvRpBlVA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C7E541F00A13;
	Tue,  8 Dec 2026 03:47:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.dev; s=korg;
	t=1796701638; bh=IOxIR9LAih2PjDuE/Ls183nUoIuD5v/AKqFm0u6vY1g=;
	h=From:Date:Subject:To:Cc;
	b=VvBWHADtYa+RuvRlHYkdpmPNNKfhkaOTt3ybN7hgKq97OdwRAz0az0vsnDT3C3E7W
	 JuFB5dXZU+Gi6iHPMQtTvy9OOy+kaPBBZmupTn7rl/A/pepj8O8+TNl/2Ec2YLYZM2
	 aQewrQ+I9xe6/XZhMiuHMoo799TlBna4JUDzUhME=
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 53F1A510FD;
	Tue,  8 Dec 2026 03:47:15 +0000 (UTC)
From: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
Date: Tue, 08 Dec 2026 11:47:03 +0800
Subject: [PATCH v3] Input: atkbd - skip deactivate for all HONOR laptops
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-honor-v3-1-a98dd1ba78e9@linux.dev>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22NwQ7CIBAFf8XsWUyBUIkn/8N4KLC1awwYaElN0
 38X6sUYj5O8mbdAwkiY4LRbIGKmRMEXkPsd2KHzN2TkCoNoRMtFc2RD8CEy1I5L2fKmVRLK9hm
 xp3nrXK4fTpO5ox2rXBcDpTHE13aUed39NjNnnBm0SkmJDpU7P8hP88FhhtrM4q8limV7o63V2
 mjsvq11Xd8DGk+q4gAAAA==
X-Change-ID: 20261207-honor-e8d133610653
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Hans de Goede <hansg@kernel.org>
Cc: linux-input@vger.kernel.org, Rey Sky <2649730335git@gmail.com>, 
 stable@kernel.org, Cryolitia PukNgae <cryolitia.pukngae@linux.dev>, 
 zhanjun@uniontech.com, Mingcong Bai <jeffbai@aosc.io>, 
 Kexy Biscuit <kexybiscuit@aosc.io>, kernel@uniontech.com, 
 Donglin Lyu <donglin_lyu@outlook.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796701634; l=2469;
 i=cryolitia.pukngae@linux.dev; s=20260401; h=from:subject:message-id;
 bh=flTFCV782KFkUBQeeJsaUsGqxD1uiEk0e0CRDLUjiSc=;
 b=2sfMJQRQnFaGVLdZjnV4xGDXN9vKgHV5eVZfAqmiT2/NfeyYOfTUo1Jh5QBkwtjDRGvfgPvg8
 TIKsqZFlI+FBq3KVaGllBn2Gb4z1+FFdwlldT+68s5rOi7Ieddse9k2
X-Developer-Key: i=cryolitia.pukngae@linux.dev; a=ed25519;
 pk=kF6wBkp7j9167keuk8Q9RvPgMRPuHlJztbLy0vbJ3K0=
X-Endpoint-Received: by B4 Relay for cryolitia.pukngae@linux.dev/20260401
 with auth_id=712

Several HONOR laptops require the atkbd_deactivate_fixup quirk for
their internal keyboards to work. In addition to the already quirked
BCC-N, FMB-P and ZQC-P models, the same issue has now been reported
on the XWC-P (HONOR MagicBook Pro 16 2026).

So far, no HONOR laptop has been found that does not require this
quirk. Since deactivating the keyboard during probe is not strictly
necessary, replace the model-specific HONOR entries with a single
vendor-wide quirk instead of adding individual models as they are
reported.

Fixes: 9cf6e24c9fbf17e52de9fff07f12be7565ea6d61 ("Input: atkbd - do not skip atkbd_deactivate() when skipping ATKBD_CMD_GETID")
Tested-by: Rey Sky <2649730335git@gmail.com> # XWC-P
Cc: stable@kernel.org
Signed-off-by: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
---
Cc: zhanjun@uniontech.com
Cc: Mingcong Bai <jeffbai@aosc.io>
Cc: Kexy Biscuit <kexybiscuit@aosc.io>
Cc: kernel@uniontech.com
Cc: Donglin Lyu <donglin_lyu@outlook.com>
---
Changes in v3:
- Skip deactivate for all HONOR laptops instead of adding new one
- Link to v2: https://patch.msgid.link/20261207-honor-v2-1-cfb8cc88b8ea@linux.dev

Changes in v2:
- oversight
- Link to v1: https://patch.msgid.link/20261207-honor-v1-1-bec5533ede5d@linux.dev

To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Hans de Goede <hansg@kernel.org>
Cc: linux-input@vger.kernel.org
---
 drivers/input/keyboard/atkbd.c | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/drivers/input/keyboard/atkbd.c b/drivers/input/keyboard/atkbd.c
index 019cfa8553f9..87ba5f79ff6e 100644
--- a/drivers/input/keyboard/atkbd.c
+++ b/drivers/input/keyboard/atkbd.c
@@ -1908,22 +1908,6 @@ static const struct dmi_system_id atkbd_dmi_quirk_table[] __initconst = {
 	{
 		.matches = {
 			DMI_MATCH(DMI_SYS_VENDOR, "HONOR"),
-			DMI_MATCH(DMI_PRODUCT_NAME, "BCC-N"),
-		},
-		.callback = atkbd_deactivate_fixup,
-	},
-	{
-		.matches = {
-			DMI_MATCH(DMI_SYS_VENDOR, "HONOR"),
-			DMI_MATCH(DMI_PRODUCT_NAME, "FMB-P"),
-		},
-		.callback = atkbd_deactivate_fixup,
-	},
-	{
-		/* HONOR MagicBook Pro 14 2026 */
-		.matches = {
-			DMI_MATCH(DMI_SYS_VENDOR, "HONOR"),
-			DMI_MATCH(DMI_PRODUCT_NAME, "ZQC-P"),
 		},
 		.callback = atkbd_deactivate_fixup,
 	},

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261207-honor-e8d133610653

Best regards,
--  
Cryolitia PukNgae <cryolitia.pukngae@linux.dev>


