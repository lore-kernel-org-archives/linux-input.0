Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798871895;
	b=MVB3IDbo9kBruLWlz+AY6Lf3hsG3NSCWGEsL5awjCdX2GuGD0DBcuVkUPl/vFj6jift0
	 SuDk3SsFe/v59vBYTdgCXGR2VQcl2F14jqAETVm7OvyfOatH2L7NLQFQLp3Mrd+6KJsh+
	 Rk76eLkrAU9CYcHXeX8NRZeM92Xza626BjF5J0MaEWf2zsco52hzQOaiJhqgruDdlB2YR
	 +/NuA/gvin8mho1nABMk3FMsPMrroJb13VtAIecx3W6sdmcvkneJ/mN1F6YfQbgsfnEqX
	 xc9JRW0H0GJf2zzk5NlkOmTYLrNRGvNG0Jz/YM23UCrm4doCDWQKMOOnIHKbFurxdEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798871895;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xns7wMnJM3dvwTRA0/h+LZcU5L1yRZNy2ZAdjUzG8Tg=;
	b=XzHcR2qbYrzFU9/0439om1RBgkrKH2Kb86selYArjdy+PQhRMfuaTkFqK/SyL3LB+nT6
	 JTP46MhmDzC7OGq5TpwG/7bczlutvTgc/dQ/RdO9velaqOa0sdQe77o+xl5OyEzlXmE2k
	 f0enpYV2oafmRBUqnWQzMlwG+qpcB9WjZZy0Tq8ysdG5cl6Zrai/kAR7jVefhVcGgO6Po
	 TLXSzjd0961dqo77w9aN1X7R95qSed2E5EvSFObtBLNzEPuh+sckEjlFuu5SGiYZg8jAl
	 rk46SZ29dq9SCKRdygms/8NXpUQoCOGsOb7X6R3pFNgjBfKzZRRd2AOClRsvlG85vlA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U8uVk+LF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE647606A31F
	for <linux-input@vger.kernel.org>; Sat,  2 Jan 2027 06:38:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U8uVk+LF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798871894;
	b=O4TvkrWyI8FxoQc7sZX7tdHylM+XY2z2WBCY4bKbcgaLDUzhEOgCwRZVGxuhpGT8DSUt
	 zKn8viGr2MbC2UJlIP8CpAnBn14i3pUPKuYuBWmSypsY0i1p2x3SOFtsz4gLxUyzhNKAp
	 KHKNoJIqfiknjx0ZPw7XH2DwZqAGHOc0VW+Nyh6wdt5Vi94AutuN8/owi91ndYROdz/+Q
	 ojTGRWvdU72bRi4zbfC65PASkThLKAGglIvI6yH+uFojFQbAI9ATuzxzFiRTMYSO/6eXA
	 PEFwFeRm1CzkojtMDdJKuQNyolyGuHB9P4CTJF8KdMNs0qcRB9t6NjR2ORK2KAaw56w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798871894;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xns7wMnJM3dvwTRA0/h+LZcU5L1yRZNy2ZAdjUzG8Tg=;
	b=puMbj0rAzVXxQFwrcJmRqOxnJwtIV1Ge0Z0z4a3RzJkdpAivQ0gh/By2LwEauYEkf+kJ
	 7Tv0UM6iRYdY8cfqOYpOXIIVmrjID+RFEo9pd1Z59Kgi5GU+sBxhU4oEj16P92DPxj3Py
	 g/yUg6XmSNmbP7imhLcfvj/Sq2RfEJzIy2EP2khBR8GaRA5//citDJwXKZseHof2FDgv/
	 iIoIDE6cE60RmGJDDOLzeiwaeLiauKnhb1UFAPNrE55eXi+k61yLeJEC+/CtMdERrB660
	 9CIKVHnOxMREpeti6PtawQKX4N5I+sJqVBwREMSMmWadZcJbRJ5xSw4uYF0Y+Sox1yw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5B48E1F000CA;
	Sat,  2 Jan 2027 06:38:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798871894;
	bh=xns7wMnJM3dvwTRA0/h+LZcU5L1yRZNy2ZAdjUzG8Tg=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=U8uVk+LFWzE8+bFnYJvau0MfHDvXx5lBSvW+1yTGVD7JMqN6YibqKMqCXUo3epxAK
	 RQ+FQCzcu4eVwuTHHR+HIotWoc9cW5xUdC0KFEQPFVucwfbce62raKi+r8VOE8zAx5
	 kV+dS4xkSB0dFEl8Nu/z2H5a/WfVww0GMQ+2nFv4Dt9iF3+dA01hwET7RZnv9oWEOA
	 jH6Zywa/rAtIRgm3zX/q2YZHZveT/mgCYWZj19DX3Ix8jmZ+W1cNg6yYzlYyMToga3
	 PylwfR8pk5rW0qXD2HCQ6RlGO2c1yNGWkLLTEjoC3MlGbXVk5iN83r1Gl8rJlFme9y
	 w9G3GG5PSYQhg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B4DBE5949B;
	Sat,  2 Jan 2027 06:38:13 +0000 (UTC)
From: Joseph Morse via B4 Relay <devnull+still_.mailum.com@kernel.org>
Date: Sat, 02 Jan 2027 01:37:51 -0500
Subject: [PATCH v2] Input: iqs7222 - use __free(kfree) for temporary
 buffers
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
Message-Id: <20270102-input-iqs7222-free-v2-1-df49a116a2a2@mailum.com>
X-B4-Tracking: v=1; b=H4sIAD6bOGsC/32NQQ6CMBBFr0Jm7Zh2iDa48h6GRalTmUQKttBoC
 He3cgCX7yX//RUSR+EEl2qFyFmSjKEAHSpwvQ0PRrkXBlJklFaEEqZlRnklQ0ToIzP6pmuUP9f
 1qXNQhlNkL+89emsL95LmMX72j6x/9m8ua9Ro2Wi2vjG1o+tg5bkMRzcO0G7b9gXRp+GqtQAAA
 A==
X-Change-ID: 20270102-input-iqs7222-free-f9b90f6335bc
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org, Joseph Morse <still_@mailum.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798871892; l=2850;
 i=still_@mailum.com; h=from:subject:message-id;
 bh=bCbUUAlIgyX68LrepgAKaOfoSnirS/EsH529AG0qvSc=;
 b=DADHEW3sbR9TlWvt63ff2hhHPCyEWERTnA2IaDq5bccYQmkArEQe7UzSdnM8NM5LuZ7aY1LpO
 AE1gIACY9TGB7vmUYuP86e8/peSqZKG6XQW/iaoZTPF8EcbHwPMo3QG
X-Developer-Key: i=still_@mailum.com; a=ed25519;
 pk=d7bcGc+qnTDxWd1aJoR3V3NFdLQI+2CPCFcfY0+641o=
X-Endpoint-Received: by B4 Relay for still_@mailum.com/default with
 auth_id=2077
X-Original-From: Joseph Morse <still_@mailum.com>
Reply-To: still_@mailum.com
Content-Transfer-Encoding: 7bit

From: Joseph Morse <still_@mailum.com>

Tag msg_buf and val_buf with __free(kfree) so they clean themselves up
when leaving scope instead of calling kfree() manually.

Signed-off-by: Joseph Morse <still_@mailum.com>
---
Changes in v2:
- Define and initialize val_buf directly at the kzalloc_objs() call
  instead of initializing it to NULL at the top of the loop.
- Return error directly from the inner loop instead of breaking out.
- Link to v1: https://lore.kernel.org/r/20270102-input-iqs7222-free-v1-1-ae71eaf973c2@mailum.com
---
 drivers/input/misc/iqs7222.c | 21 +++++++--------------
 1 file changed, 7 insertions(+), 14 deletions(-)

diff --git a/drivers/input/misc/iqs7222.c b/drivers/input/misc/iqs7222.c
index 0671542ef8ded536725597ca0253e0643b19e8d6..473d7050fdfc44cae0b07aba54e64697110ebb4d 100644
--- a/drivers/input/misc/iqs7222.c
+++ b/drivers/input/misc/iqs7222.c
@@ -6,6 +6,7 @@
  */
 
 #include <linux/bits.h>
+#include <linux/cleanup.h>
 #include <linux/delay.h>
 #include <linux/device.h>
 #include <linux/err.h>
@@ -1703,9 +1704,7 @@ static int iqs7222_write_burst(struct iqs7222_private *iqs7222,
 	int msg_len = reg_len + val_len;
 	int ret, i;
 	struct i2c_client *client = iqs7222->client;
-	u8 *msg_buf;
-
-	msg_buf = kzalloc(msg_len, GFP_KERNEL);
+	u8 *msg_buf __free(kfree) = kzalloc(msg_len, GFP_KERNEL);
 	if (!msg_buf)
 		return -ENOMEM;
 
@@ -1743,8 +1742,6 @@ static int iqs7222_write_burst(struct iqs7222_private *iqs7222,
 		break;
 	}
 
-	kfree(msg_buf);
-
 	usleep_range(50, 100);
 
 	if (ret < 0)
@@ -1877,8 +1874,7 @@ static int iqs7222_dev_init(struct iqs7222_private *iqs7222, int dir)
 		int num_row = dev_desc->reg_grps[i].num_row;
 		int num_col = dev_desc->reg_grps[i].num_col;
 		u16 reg = dev_desc->reg_grps[i].base;
-		__le16 *val_buf;
-		u16 val_len = dev_desc->reg_grps[i].val_len ? : num_col * sizeof(*val_buf);
+		u16 val_len;
 		u16 *val;
 
 		if (!num_col)
@@ -1888,10 +1884,12 @@ static int iqs7222_dev_init(struct iqs7222_private *iqs7222, int dir)
 		if (!val)
 			continue;
 
-		val_buf = kzalloc_objs(__le16, num_col);
+		__le16 *val_buf __free(kfree) = kzalloc_objs(__le16, num_col);
 		if (!val_buf)
 			return -ENOMEM;
 
+		val_len = dev_desc->reg_grps[i].val_len ? : num_col * sizeof(*val_buf);
+
 		for (j = 0; j < num_row; j++) {
 			switch (dir) {
 			case READ:
@@ -1913,16 +1911,11 @@ static int iqs7222_dev_init(struct iqs7222_private *iqs7222, int dir)
 			}
 
 			if (error)
-				break;
+				return error;
 
 			reg += IQS7222_REG_OFFSET;
 			val += iqs7222_max_cols[i];
 		}
-
-		kfree(val_buf);
-
-		if (error)
-			return error;
 	}
 
 	if (comms_offset) {

---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20270102-input-iqs7222-free-f9b90f6335bc

Abra cadabra,
-- 
Joseph Morse <still_@mailum.com>


