Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798870985;
	b=JJ7LWKDgBgCcocg1CbwX44xAkOaN75TYiXjnv2ehnIwJ1YQZW3rjLnlZcLldCwoo4Kzh
	 TgI7xijiby2j4l8BBxM9j6wH0FKxn84Iz/vAgXbRZTsRI1uJKclWw2s8XBZkoBlWY/rGu
	 ONE5PmsHZl6rAcAvpc8aZCWdj5O1bWm6iTGtak/M/fr3Xp59FsiHMq2spJA1iC0RiwwVX
	 tPp4Em91JrX2bFtuyb7oTx13QEXAhj0I5ClxAr4B2llb4YtALBiIT82T+6UYnALdQvAI1
	 RCOK3E2dDZ4T2p52XH8Cf9oL6rkPvLykfYfZDSheL+R+YYRGFRY9vM01Tg21N1Hs7kg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798870985;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gWEAmnO1ypUIlFqHAwmo0CNwtPJ5A8t3c4NwNlA3I3I=;
	b=Malj5g5peYhifSQDJpVdcIC9uet5TLRQvZxE83QCnF4UiaLsF9uz2JkCxAZ71W/df3Cl
	 UQTyO8DUyCO/GLvI41fT20Y3kAFsRLtVmAVib01PsBsC/ilO69ge0CQSnBcggOeYNpkdD
	 dybdQcnKibShJg/OvJ5TdiEuZb+kspb+zJen9DmFcmU/K9/bIk0mc1lzMDAMU4Wv4jDDZ
	 hZdPYZ0Voq5z9E4Af8w+V2OVkaaQgWfwCpz+mgTmS8P7VgnTew1Fm44ZH8u8UAJr+k695
	 JX/CzRE5BgZYy24ljeCf7CtOQOZTUcbYufNlChLOPdaEjqUpqvATyoFfZaE0HLG4dVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G4ETvtkt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3328A606A31F
	for <linux-input@vger.kernel.org>; Sat,  2 Jan 2027 06:23:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G4ETvtkt
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798870984;
	b=j/O6N9mZgS32uuRpzqdLhlt17WkY/+CM4Y7GPCvQZNHLYX9olaACWuw0IVjrsyJaQwJ8
	 Tg4zmscCg6lNflH1GNx4lAzg9CaUxRWp1U1Bm7Yha/ZO81qBUBCQoIYp9CCR77bdTWaMY
	 VaRhBxQ6K+YiUoi6uVK/7dvuWVOKMdU/C07yrdcQPaMv8lpkkEbom+gBULB5Vx0XpYOGp
	 NQpPe6byhUmUVjpEv9fmrTrQ+z/Ane2SZFY5e8El7WjGpE7qL7vxzNTekU9OrLPWOrbVQ
	 aSh6Bn8Aj50JTIYLRnz4wpbxSyWbBXrNHiqGz9YUUjcG+xF2gE+c+1riK64apelYotg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798870984;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gWEAmnO1ypUIlFqHAwmo0CNwtPJ5A8t3c4NwNlA3I3I=;
	b=c8nwXNr+rO2F9RMQaBVimSqP2LkPibUJGPzgaafP++omTx4O3VYtH/jNWWcu+lV+xQaS
	 Kkq7wlxGZsSgthhM+CB5UytjN5/qENko20iu0+GEJCiwucPwpcGkIGrIrh2ISM0HSADus
	 u18UHJ6lpczjBNUV+npObCLIgPjMkg9jweffO5yBXlMeVUgnMm7B2bDuqKiG8Kg040p50
	 2babUUJBVtdPNZH6Rp5yQm3U8n705sDPBEt6dm1w+cAMJxVEf1hDPR7LkkkEMVDIqM3N9
	 ChRQybdcEIRxDh0nF4sotU4qrMbGTale/71+SBe5YRHJgqvd1R2orjdpc/ZioDCGDOg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 732601F000CA;
	Sat,  2 Jan 2027 06:23:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798870984;
	bh=gWEAmnO1ypUIlFqHAwmo0CNwtPJ5A8t3c4NwNlA3I3I=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=G4ETvtktp45dyVOfw0mkqUinLjkAWaOYMoyiCTFIeu8UWk292k4m1AsF7KPfejGvy
	 6x7dcWjMfZXLISi/8PubsBiGcAtvYh6nmxTzbmKft/e055UWcsw2K4e6ViIzFY38CJ
	 03kgZ1ZIcP8CqKsw/cJNnXWbfhrmYYGDhvOf6/f9p8lsGFacik0t1ouaM4HlfB59I2
	 sskKiMvBjC7/9QrT5H6LlIOIlM5HdSKgUblT7+VjL/nE+mH3cMsCufmUD1fRrQVTGc
	 hp5YkjaYOPs+f/RJPIRYWbSu/dnfidI7lHj1jVIbgsKhbfCZI1EiN2UZWwcWVtwXZ7
	 4BWtipkmcsWMA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C991D5949A;
	Sat,  2 Jan 2027 06:23:03 +0000 (UTC)
From: Joseph Morse via B4 Relay <devnull+still_.mailum.com@kernel.org>
Date: Sat, 02 Jan 2027 01:21:23 -0500
Subject: [PATCH] Input: iqs7222 - use __free(kfree) for temporary buffers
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
Message-Id: <20270102-input-iqs7222-free-v1-1-ae71eaf973c2@mailum.com>
X-B4-Tracking: v=1; b=H4sIAGKXOGsC/x3MQQ5AMBBA0as0szZJO4JwFbGgpsymqkUk4u4ay
 7f4/4HEUThBpx6IfEmSzWeYQoFdR78wypwNpKnRRhOKD+eBsqeGiNBFZnTt1GpXl2U1WchhiOz
 k/qf98L4f2kPD62QAAAA=
X-Change-ID: 20270102-input-iqs7222-free-f9b90f6335bc
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org, Joseph Morse <still_@mailum.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798870983; l=1972;
 i=still_@mailum.com; h=from:subject:message-id;
 bh=1NHT8ib1HA+jLEo/Bvau/gtUT2CJQ1BhMG4u5ROF5dE=;
 b=6/qBdVyKAw52kQhqVhMewT0Fr6CsupOQZSOU1AXfEBXwUIQFf9NSuBEMC5BfGWoYVuF4jN23j
 4OpV6nmPbEeDw6SGKTF0zsTwa/Zp4aBN59p6DLxrez2ZCoT8aqHGymD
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
 drivers/input/misc/iqs7222.c | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/drivers/input/misc/iqs7222.c b/drivers/input/misc/iqs7222.c
index 0671542ef8ded536725597ca0253e0643b19e8d6..277e59075769f30591f56121824ef77d4fe67771 100644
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
@@ -1877,7 +1874,7 @@ static int iqs7222_dev_init(struct iqs7222_private *iqs7222, int dir)
 		int num_row = dev_desc->reg_grps[i].num_row;
 		int num_col = dev_desc->reg_grps[i].num_col;
 		u16 reg = dev_desc->reg_grps[i].base;
-		__le16 *val_buf;
+		__le16 *val_buf __free(kfree) = NULL;
 		u16 val_len = dev_desc->reg_grps[i].val_len ? : num_col * sizeof(*val_buf);
 		u16 *val;
 
@@ -1919,8 +1916,6 @@ static int iqs7222_dev_init(struct iqs7222_private *iqs7222, int dir)
 			val += iqs7222_max_cols[i];
 		}
 
-		kfree(val_buf);
-
 		if (error)
 			return error;
 	}

---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20270102-input-iqs7222-free-f9b90f6335bc

Abra cadabra,
-- 
Joseph Morse <still_@mailum.com>


