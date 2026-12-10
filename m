Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933915;
	b=p66z8HZrAZvIsbzeHM1P3MwwS+4opaqbEl/huuwgc2er5Au+DJs3jkzOCiJKFXJrzc6F
	 hd6cbhH3vDTFa1TabXHyeGxKmOBD5ISsZ3zyztczwT7zIZam7k8leKPtsYaQKGMuo9daZ
	 o+zD2WiwGXtiAAFzjpgXF5jKSnoOoil3Gar/UYdmQT/Efb8ZB4YBaCQlcxRkKHxj/YmtV
	 pVDf4UWHo/MNECCXTpwdmsKogT7k/PjRoFv9LSyJcX/VVNKLch3dGkF/g6ouepvs65Abk
	 0TvhaG5kEIixGVq4RRQKxYow0lVQCm9plBMz5b6BMzmBnRp1qnEFig3nzb7Nwmbh0Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933915;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6hOOPNcHBbDLoVzXPhK02gt2pGKRrMfy0Pc2dj/DmCQ=;
	b=CEhLsKGAMa6XO6S9fPVu/3zbvVZ0C3HAMCMhBpmOVtZFYwdmIlroSbSVy7hjX5K2WRUO
	 8pCh1pD8XK+TMzbItU30PE2tIvsjVZ7dXcdldpSxHupTio6xFSA2xL1elfjehPLrpHQRJ
	 7aJyANzADJ3i/zCie6STfRCElg2LD/vKgUNrJTjqJrdkIuq/o9wuUZ4lfXeTG4X8uMDES
	 4slOlXI6uphZ8s6PyKLOb9FJn7aCUsQWw4pU936Go0jAA8vUNOhYAWG+vorR64mkEgugZ
	 DgoeVJ0ZFAaMdaTEdeCsx5Y1h8ZaRqSfESiF/tZjITb/nQ/YzjUW6/BM/A2VUsfZZgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ig5V/+GR";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18B33606A31A;
	Thu, 10 Dec 2026 20:18:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ig5V/+GR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CA3D1F00936;
	Thu, 10 Dec 2026 20:18:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796933914;
	bh=6hOOPNcHBbDLoVzXPhK02gt2pGKRrMfy0Pc2dj/DmCQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ig5V/+GRvz3J2MYecAQgTh6UToPXyNxwtq2ZXzYADNro5D1+dCODd3TX54apkjC4E
	 EPOH7dp4/JXyGFUPjNWzItCeH76ceFPhhVmAa5dhFeXhsqc1BX4u+g9Llckf7YvMoj
	 im4n5XNbZuujKQG8Vraat2RQvkxjliAmgn/FlV6isZAa0+0ACGXS4nQ/yeANGaYgAO
	 4imQKmmVFDyPFGnk7FyNcwuf4AMlYDIVJkDzmGPOAomZKBvLbbyzU+qiZY4t/QEbvW
	 4jS4QNLoFVc1ikAarWBx5Wops0pxbpNZWg7lPrZoF3I3RSBEQSH6CwGbnLvrTyOQMa
	 NlCGW0hC9MOhQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Roderick Colenbrander <roderick.colenbrander@sony.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	=?UTF-8?q?Barnab=C3=A1s=20P=C5=91cze?= <pobrn@protonmail.com>,
	linux-input@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [RESEND v2 10/10] HID: playstation: Cancel DualSense output worker on create failure
Date: Thu, 10 Dec 2026 20:16:21 +0000
Message-ID: <20261210201714.3623433-11-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210201714.3623433-1-lee@kernel.org>
References: <20261210201714.3623433-1-lee@kernel.org>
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

dualsense_create() schedules ds->output_worker via
dualsense_set_lightbar() before registering player LEDs and assigning a
player ID.  If either step fails, the error path returns without
cancelling ds->output_worker, leaving queued or running work accessing
ds after devres frees it in hid_device_probe().

Call dualsense_remove() in the dualsense_create() error path to disable
further scheduling and cancel ds->output_worker synchronously.

Fixes: 949aaccda019 ("HID: playstation: add DualSense player LED support.")
Fixes: 182934a1e93b ("HID: playstation: stop DualSense output work on remove.")
Closes: https://sashiko.dev/#/bug/linux-b657d8df-afc1-429c-9bf5-b2583501dedd
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/hid/hid-playstation.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/hid/hid-playstation.c b/drivers/hid/hid-playstation.c
index 09c9728cecc1..5b713e858cfa 100644
--- a/drivers/hid/hid-playstation.c
+++ b/drivers/hid/hid-playstation.c
@@ -1921,6 +1921,7 @@ static struct ps_device *dualsense_create(struct hid_device *hdev)
 	return &ds->base;
 
 err:
+	dualsense_remove(ps_dev);
 	ps_devices_list_remove(ps_dev);
 	return ERR_PTR(ret);
 }
-- 
2.56.1.987.g2ec0ab4260-goog

