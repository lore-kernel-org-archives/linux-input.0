Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797311431;
	b=gHvULMbaBRuykAlaqGTooLb19/Cmtywe5QGVi6JrOXZtsvOWsQxtzYSZxwEUDapq6j+U
	 Qk3klvjg5npX0SWNcJOWK/VgRAtmuQJBr+4JnY28C3fWvt6WMpJByr8cRUyHW/m0ao8YZ
	 sorWg+rL0Kyge+9ddR93dKTupz94KEO/rH1UCvMEfLRey1+H5cd3bCP985AjGH0+kF4Hj
	 KZG3m1egPUWlFu44zLq06DJhLiemzAX7O60NZ9Vdvhh0MRmsNKZeBl/u6uKoJsGZ+ZAf/
	 tSQ3ihsuYcoB6I6gKiCKpw4EAhw+duxD0O0wvBUIPMVki8cACerULDUoQpFiH1/v5fg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797311431;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bqUBZWP6zc5rUOrPKM0SWnKQg5JeJ3HxWSjuq9ESmKA=;
	b=oIRDZpD3vxDSnvnUDkt7tnJs8NqbS+NgA34G3E8yWQazgykvwTEAUkXCPJ1ylIc0qhSd
	 r4cyGm+rYfW3Xeowdmq+NRAosHN2S8wQp7owbKDS3ZjZRsNqkLGHh3onmb0cwpJ3Xoybl
	 teqh8ptiiwyd6gYWbJpLZqmFuh5DxgXGP76Sg6ThNBwKdiiP+eT6m8SCAEY8i3NfVIKFA
	 MWrapI1day0OAbU9BjewVOCn4k/tarFEeKn0tuT4Am2cGSJXWerkYOsGwY878xJ8q5oxJ
	 OVKTlDe3j08gXP98edk2i9ywb7AWf5VjUGOdzrftL+zwp6ooQY6+gi3J62joGhIVm1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CvRnlVOR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9D3A606A31F;
	Tue, 15 Dec 2026 05:10:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CvRnlVOR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797311430;
	b=wo+1KbLva6A8OzYcZrXUWDPhqZEL8eSQ/jBwV/W6AVZlPpbDjsU3mEZEzStX8abUtlEU
	 w66YVyiz0DP8H5uocx/zPAIUFD0zcsn0qcjomElLVVt/IjxfJXzie5szvZWbzOcqFcFqM
	 y8g4PhHCFeZ86/tKKgHyGTx26zQK48ZFDhrA5CzVelWBgRojbJJV08LqevmnmtyirtvN/
	 hT1X0SGGwWBxFFQNoKn+TtcqfkHwNCeCdbjNsCWQdFlL0KA2lNuQvH5sWA5ux9nOh3802
	 VaMtoEWRSaNkGOFqoLYelEnKFTP1XolqOoiMHJo4SUGc6yVXdwhAIl6/yRQgMAAunKQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797311430;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bqUBZWP6zc5rUOrPKM0SWnKQg5JeJ3HxWSjuq9ESmKA=;
	b=gpf57FwnX5W7soioDqf8Z7vTRr9BXR7AMV4L+qvB/ucWQ25qY/+OmweuetujmxzGAo3e
	 sV1tkP+bia21UOYab2azycZgPWoC+fRAdlkD6/z5wX4fTWDo6cRVycgL9zTC1szAK2qSm
	 5gWHbng5BEUMN9zy7CmGLjk6svfh+fdqUJbcHACeSd+HqpOlAg7YSvlRHPWOiJ3FB1ZAc
	 rZBOLZxJXYToxaTEBCbNRs59CzFnewoD7PCFR08oGdhprArxyVANdfACm/Kj2pym66fyn
	 HFgUOprUPPHaQPAZSnxXdmdVRXlfCvsQgdMeo7Ksz0p1ZDMUAbHNlTIRq4MUw43ylUA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5BFBE1F01564;
	Tue, 15 Dec 2026 05:10:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797311430;
	bh=bqUBZWP6zc5rUOrPKM0SWnKQg5JeJ3HxWSjuq9ESmKA=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=CvRnlVOR/AghzIEIJ6vkRC6q/u3vKHW9/m8KLzgSgEaNkYr30WQQhZWnjJHq2NK1N
	 jRhpC/ulhoPBNFzMTtDCWPGAwqmxT8MKTDQupIDsfamaXnH4aqnbcWahA4tXC7NRWE
	 CFyYx4pwM2G0i42IbzV5koi90dj2TgYBaquWvTx8RryupS7Hg2dTkeQ5k4TX8yVoq+
	 V/+mZgqjPsxHopnZZ98ceTVLq4enGKznRWCRPGOOZtmPq43IaFUORB+uIvRTBFVBKv
	 LCKlnnd03q2aY2//Gn2HiRtEpDOlplxi56/p9FJ8XYl7Kp54k+DYtW5qvSUvOgAWhb
	 PIxuXl+26Nchw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E5CD553F8E;
	Tue, 15 Dec 2026 05:10:29 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 13:10:30 +0800
Subject: [PATCH] Input: silead - read the whole touch report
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
Message-Id: <20261215-silead-touch-report-v1-1-dda48792bd47@gmail.com>
X-B4-Tracking: v=1; b=H4sIAMXLIGsC/22MQQrCMBBFr1Jm7YCp1VCvIi6SdDQjkpSZVITSu
 5vo1uX7vP9WUBImhXO3gtCLlXOqYHYdhOjSnZCnytDv+5PpzQGVn+QmLHkJEYXmLAWHoxmcHY2
 3o4X6nIVu/P5WL9cf6+IfFEpLNcM7JfTiUoht+hdtCmzbB7YDtruiAAAA
X-Change-ID: 20261213-silead-touch-report-4514a791b797
To: Hans de Goede <hansg@kernel.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: platform-driver-x86@vger.kernel.org, linux-input@vger.kernel.org, 
 Maoyi Xie <maoyixie.tju@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797311429; l=2364;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=TNTw1lKzogC9ycINYXpGgIqw5ZJHMr+pLHPTuxuBJXo=;
 b=nYBezKoUv2pE0M10nBhizGsHeqGXMHm78Y94ap3I9fyR6N+Azdtt9vbhBUZrMovloEFXd3M3T
 Lj9mksnLYJcCqSZtxYAbWoPrdi7uunCspN6Eccx3YV0XCjymtWMsZ6i
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com
Content-Transfer-Encoding: 7bit

From: Maoyi Xie <maoyixie.tju@gmail.com>

A touch with eight or more fingers makes the driver report touches 8
to 10 from stack bytes that the I2C read never filled. With
CONFIG_INIT_STACK_ALL_ZERO they appear at one corner of the screen
instead of the real fingers.

i2c_smbus_read_i2c_block_data() reads at most I2C_SMBUS_BLOCK_MAX (32)
bytes of the 44-byte report, and the driver ignores the returned
count. Touch 8 starts at byte 32.

Read the whole report with i2c_transfer(). The bus transfer is the
same but 12 bytes longer. The vendor gslx680 driver also reads all 44
bytes at once. The probe already requires I2C_FUNC_I2C.

Found with a CodeQL-based static analysis tool that we are developing.
Reproduced in a userspace harness under MemorySanitizer. Not tested on
hardware.

Fixes: 3197704cae5e ("Input: add driver for Silead touchscreens")
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.
---
 drivers/input/touchscreen/silead.c | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/drivers/input/touchscreen/silead.c b/drivers/input/touchscreen/silead.c
index bf3e42be49e7..ea9da3fc3ed3 100644
--- a/drivers/input/touchscreen/silead.c
+++ b/drivers/input/touchscreen/silead.c
@@ -245,12 +245,27 @@ static void silead_ts_read_data(struct i2c_client *client)
 	struct input_dev *input = data->input;
 	struct device *dev = &client->dev;
 	u8 *bufp, buf[SILEAD_TS_DATA_LEN];
+	u8 reg = SILEAD_REG_DATA;
+	struct i2c_msg msgs[] = {
+		{
+			.addr = client->addr,
+			.len = 1,
+			.buf = &reg,
+		},
+		{
+			.addr = client->addr,
+			.flags = I2C_M_RD,
+			.len = SILEAD_TS_DATA_LEN,
+			.buf = buf,
+		},
+	};
 	int touch_nr, softbutton, error, i;
 	bool softbutton_pressed = false;
 
-	error = i2c_smbus_read_i2c_block_data(client, SILEAD_REG_DATA,
-					      SILEAD_TS_DATA_LEN, buf);
-	if (error < 0) {
+	/* An SMBus block read stops at 32 of the 44 bytes */
+	error = i2c_transfer(client->adapter, msgs, ARRAY_SIZE(msgs));
+	if (error != ARRAY_SIZE(msgs)) {
+		error = error < 0 ? error : -EIO;
 		dev_err(dev, "Data read error %d\n", error);
 		return;
 	}

---
base-commit: 4d9765c05ced135d791044b37822c17e99acfc69
change-id: 20261213-silead-touch-report-4514a791b797

Best regards,
-- 
Maoyi Xie <maoyixie.tju@gmail.com>


