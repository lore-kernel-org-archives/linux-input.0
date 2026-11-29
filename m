Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795937206;
	b=3bCUrYK6aR0/Txvf4nX9/3rtYGhheuTUE8HSSxc3JCynagwrLCrlzFwIsTdBOcrzkL/9
	 /TPWNbrkdO6PVbvI8ZXJKh0ngctipHwNLFDYvRpFNgBChGpN+YU4+2jkDfsvMTOeSo20D
	 25XLHy/KltynkfIL53YHkwzpmymgCTRbFBVfO4PVd5l1/qEyZgCSQCsOhOnWXMqGEG1wY
	 iOTXs9S/iX591oPuBMFsS3/2NNm6tVgvoojhF26ZWbkmf4VvvBgj6dQ6QIFMbxdzgEBIY
	 whNzzgtO6Dn7/hVmODx3MS0D7Il5QGGBJh7diffeT0vsZJcU3Xj/Nd/T/iryjCsX5Mw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795937206;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bpopGlG7HKaiTqoYHxnqtxUBguML6AM6p5yT0zqmnco=;
	b=TuS9qJJ49eepLue+XnaTzweVx6/CVn8aW89TfaprOELqIWoPI3GNxCjoMi6zFxk/uBvT
	 rD21ktdbhBGp1wsf7a8Hdur0aqAJ2KOrr2O2YAuhh9L8vNxtU5M3m7K01nVXRNS0LgY0z
	 Yq4EiYo1MTXRM/Kxzxd8+Mx5hvOaRTsScHfzRj0vZQ76xJBXH8cRvvJOUycGh/BOv/Fs6
	 Ejhf9tDnaKYDc2FXbihSSsQb1YWGI9n82KNmWL5ZlqVv6yfXvQfa094827scqCnfCjXY9
	 bgowpy7kOueD5N4PvnQt5xl5Nj6GvR1cNndeFyoGippluAidwMR/wbt2V5xn4LfxKug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I3rI3FcA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF540606A31C
	for <linux-input@vger.kernel.org>; Sun, 29 Nov 2026 07:26:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I3rI3FcA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795937205;
	b=hERf2amxs86C9vCQ8HJrS1xHvs8Rny9AwsoAib7SGAoERGmeNAMYso3OWb3o9ZF98Kl0
	 6KdsDxLneT7Fk5gDVRxdzfcUAThl+jqRAFfD/kydvlXl8u1NESEWQRbHbwCqdumErEz2A
	 wNWJ+a+KpaHQKU06yGah4fRmrSJq6P4bn8xVbb7xnLtDG7LM/DEtcPn4BQ+sFIVp5btYp
	 WXqM7WUOxxMBURyJmUerU/rFxH0AW5BWdDdRQYJKXAqhuEuUCTbtx7JLbvu8rbijv7C20
	 RXECyNKLZNnsKjHOgvkxfVZJ4fereFYjJhVYlih3bBlKsAAl/i/a9zOsWziHfofQt+w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795937205;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bpopGlG7HKaiTqoYHxnqtxUBguML6AM6p5yT0zqmnco=;
	b=QKQ8ozDWQc2VV0ZW1d35ugUK9RTxhIjgqg0RPK4xywqiuAYaC7TcVkPXBJqUXQnSUvDd
	 tBn7l9ogZYkGd03aK43bM2o/jkUQD1gVKVQXDO5/x5124Xrrykx2DsGeBBo8QPhO7kH6c
	 Pidv3TrTgXeJYdpbC8n/ZclGpSB26rUt3kp8l+WxT2gPoibTWy8X5dWBCE+cNUF4fJxbS
	 84yALqc0T4E1rB3cxoiL5bURrWwrimcCs/DNA6B7+QRpkc7oMrmAe+yzM9Ae4KreFmfnm
	 SxumE0BGU+Ubsj8UeFZW1VYzPukAoA8ASwVVORIQRPbiY0KrdBMiq4OXmFewnaHpFCg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3807E1F00896;
	Sun, 29 Nov 2026 07:26:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795937205;
	bh=bpopGlG7HKaiTqoYHxnqtxUBguML6AM6p5yT0zqmnco=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=I3rI3FcAnMXjn44kP63Rzqr6BIL+J/y+GJiK+VwGsO8yaxcSHBuZFtZkX6ZJCcoDb
	 1IyRkPJpWDO/tiGEXPHIA8tTUU0ZOYP4b+E6Dci6wbXl2myz9NE29b5ypTPP0cSid3
	 rbk1c3rCeyymbjuG6IrYHhiQpzqm5YQ53Mp7OovZ/7lUhBH3l9ZrX3NSSismVndX+b
	 vgrSMDHMfQX/VKzv1loZ4uANM4OK2KdxNRwFM3b4krcxo+s2bluxKpPHbDvF0vuVUC
	 JlXfGZBf89PY75JvpO7bHNHHS0w5vdOnS873kiFv47dg9udcwkuFt2M480PnBEdmJL
	 1LOA6g8RKt6cg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B4ADA4E366;
	Sun, 29 Nov 2026 07:26:33 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Sun, 29 Nov 2026 11:26:31 +0400
Subject: [PATCH] Input: bma150 - Fix runtime PM usage count leak in open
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
Message-Id: <20261129-s2p-c10-v1-1-a4e4c4a3cdad@mbzuai.ac.ae>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXM0QpAQBCF4VfRXNsyS4pXkQt2ZhkXaAcpeXeLy
 6/+cy5QDsIKdXJB4ENUljkC0wTc2M0DG6FosJktEW1l1K7GYWbQe6K8zKlgglivgb2c31PT/ta
 9n9ht7xzu+wFQ9nr/awAAAA==
X-Change-ID: 20261129-s2p-c10-1ffdd363d4ed
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Jonathan Cameron <jic23@cam.ac.uk>, Alan Cox <alan@linux.intel.com>, 
 Eric Andersson <eric.andersson@unixphere.com>, 
 Albert Zhang <xu.zhang@bosch-sensortec.com>
Cc: Dmitry Torokhov <dtor@mail.ru>, linux-input@vger.kernel.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795937193; l=1766;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=Vi7cS+GwNFwFBsar/B7BF5X/Q/A2XEOwv2mxEJ1/28Q=;
 b=qeqzEv18ROj613k0hBcKD1RnBt5fndQnejlZKzYwotLHY8418YUqG8RVeuTVf3k6aZHWiZFMG
 4+zGeKyFhExAq3j8bY6wb1++ozSmNpGU5DLavU6B7xlfqkzAL/JxwHI
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

pm_runtime_get_sync() keeps the usage count raised even when it fails,
and bma150_open() returns on that error without dropping it. The same
happens when bma150_set_mode() fails. The input core does not call
close() after a failed open(), so every failed open leaks one count.

Drop the reference on both error paths.

Fixes: c17ca3f5a2c9 ("Input: add driver for Bosch Sensortec's BMA150 accelerometer")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
Found by checks derived from the spec2patch kernel API specifications,
with the help of an AI coding assistant (Claude); I reviewed the
analysis and the fix.
---
 drivers/input/misc/bma150.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/input/misc/bma150.c b/drivers/input/misc/bma150.c
index 16aecc9b5ef4..67c0804e5b3b 100644
--- a/drivers/input/misc/bma150.c
+++ b/drivers/input/misc/bma150.c
@@ -347,8 +347,10 @@ static int bma150_open(struct input_dev *input)
 	int error;
 
 	error = pm_runtime_get_sync(&bma150->client->dev);
-	if (error < 0 && error != -ENOSYS)
+	if (error < 0 && error != -ENOSYS) {
+		pm_runtime_put_noidle(&bma150->client->dev);
 		return error;
+	}
 
 	/*
 	 * See if runtime PM woke up the device. If runtime PM
@@ -356,8 +358,10 @@ static int bma150_open(struct input_dev *input)
 	 */
 	if (bma150->mode != BMA150_MODE_NORMAL) {
 		error = bma150_set_mode(bma150, BMA150_MODE_NORMAL);
-		if (error)
+		if (error) {
+			pm_runtime_put_sync(&bma150->client->dev);
 			return error;
+		}
 	}
 
 	return 0;

---
base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
change-id: 20261129-s2p-c10-1ffdd363d4ed

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


