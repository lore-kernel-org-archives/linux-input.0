Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797305356;
	b=dQ1LqX/DGyINZQs2wKPvW6fpsAeMzq0GbSLcpo/4MlY8PktAuQX6C195PMIzOPv5/RXF
	 pYgYIj7DdssWZ9mXWK+kys2DozPpvfX26Y1nOzlSnrVGJLuRv0L8RY8j98rJlTTzqSi9j
	 vNLxgAB2G/QXmZrEQTAudgqUmtEh8qlOTT/4uHxFofj/qS3K2+A1alrKBclH3uWaVYImn
	 Qe9IlBoTVa4IdaoA3MDksP4sV1EOzo8dRIr0ljmRT1jYQHRjoO/mlIhTtEXESYViFdnzf
	 mZdz6F3GE2zO+zEEPzEGTwFkRGe4toM+r1Vc25wCZiOSMwX7UXLlgjlbVLseuGu75Ug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797305356;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8HKPMTtvi0RWldsKnsrkw+BXJBL26bbsjFkqNlN7jDI=;
	b=DMf36ecquyyc1HUVpz4M16kGTkedWw8QhdRqiSdz+xH0T6pJLPOQj6K7y4uE8N/f77Px
	 VQwODe2lnT8Ri18SE4STl/Fz03hKOm7NFgbzDG1eK3tmf29cOfZi23BorhNHEh7YxwvUt
	 ZQgpNxRH/dc4w9hs0LNOroV2PWqDHEs1sqNPSTUYAiU3cVxscWgD6mAJuvdNuiYTNnBZ7
	 YcyTNLssTiJQ82JyJzuYFfMMqf5bKiG/GKtdkOB4+iH3fI5gjOJ+J55sLFUCdAlRd34YD
	 Ef1opUdI/pDmVUcs/cVF2+/MC3lOak64l39lJyRumSm1mhSdfOcLKegFR1XYm96POuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ocbu960I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CB9E606A31D;
	Tue, 15 Dec 2026 03:29:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ocbu960I
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797305355;
	b=N7cZNLcvsshHGOL6dY6e8qAiI+phVWlva1CVZ8x9WqGhs++oDArT3DMhwn+cF0d0tId1
	 TXIIMihH9lYIFs6XuNQP9N7015BVvv0qHeE/RbU6ElPukGltfXQyY1WyA0CWQTSQT/JQT
	 9Nuz9C4exoPr65hRANFDwZwm7eP5vaB59oUmHXn2bZWmwGPTBS7OHtFWYpZ0vKbJ5afIK
	 B4kM+8uswn93U0MvncLFrqy/Xog8U/FSB0kbDHVf9CHk1fdZ4YhACvv1LMU1doMRglHTz
	 fPq3l4DUZ7D5VfjtXoEfNa4W7T56QbivK1sd3BWkP8t776ZV7EHArpvQW9KBrVgO99w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797305355;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8HKPMTtvi0RWldsKnsrkw+BXJBL26bbsjFkqNlN7jDI=;
	b=eC++5X0rZEnelFTjhMDVVkz7RoCL7PqQ7tdpV+DPNnBYNnNDYT4CQjveXct5mOr7IaGx
	 lkmRuUImX8KtQD6OO0oo3fOrEVQNWfZUQyqGNHNE3z51Id0GLkzklao7Wjv16qUsguT04
	 veGYtKgc51pXsZoxiu3jUG0j6TMNeHjebomIuwaJmL3hWznm5cgChoc1jo5SIIIx6Ra1n
	 Y6ZCNJX5ElbaU13cc+Lq0AcmeEASYvXbRVModWTSqgW62jkQ4wR6rYR4ol4Nkzau/w7kE
	 6EHgJ1m8MdQo/5X1icO6Y/VKaP/kQdYg69LEo+UM36x92bC2b+LKlV7I+jyRI3/IVCQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 35F9F1F00936;
	Tue, 15 Dec 2026 03:29:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797305355;
	bh=8HKPMTtvi0RWldsKnsrkw+BXJBL26bbsjFkqNlN7jDI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Ocbu960Ih4xSkAvnc0Pnvw5tx0rc+WiBIaM3q6gAFMXxkl1yWj4hoiAEFZgLJVxhi
	 fVYX5Wa+hSkqdwkzGMMAUihpu3wQwFE70CEwAeIiu+a6fWwqMGtKSUciqyjownrsE8
	 h1VwfQZfoiYct0WXeaqPkGEJqIicQa/btwIy3VyJUx6HHQPASdpL5DIRx7Pqsx3u/1
	 d+/ag4P5n6HUaZRg/Ag+SLyC4WCz+5zZawSu3Hqk/jLPj3q4dKaUHaiSDGCfxQ86Bf
	 kvQaAAU6L+sfpLlN5BXNT7YzYmaLFz+sxjzHCyTsW+iq2iqQ/uX4aX3ZtTHFDt1z+1
	 BwCMsMZ5yJE2w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8D0AE53F4F;
	Tue, 15 Dec 2026 03:29:14 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Mon, 14 Dec 2026 21:29:13 -0600
Subject: [PATCH] Input: spaceball - zero the driver state on allocation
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
Message-Id: <20261214-kbug-l2855-v1-1-4c683af63ae7@illinois.edu>
X-B4-Tracking: v=1; b=H4sIAAm0IGsC/yXMTQ5AMBBA4avIrDXR+itXEQutKYMgLSIRd1csv
 8V7Fzi0hA7K4AKLBzlaZg8eBqD7Zu6QUesNIhIZFzxho9o7NgmZpkxJaUwRFybTOfhgtWjo/GZ
 V/dvtakC9vQe47weQZO8/bgAAAA==
X-Change-ID: 20261214-kbug-l2855-b88ff939f6c7
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797305354; l=1667;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=VjPLQR9eUv7LDY5pg6qjGemYiaf+Z59jMVQjJ2vXOHA=;
 b=nkFrXLvQ36WeI0q8JnhwQOLsOQM2x+4DK3GLnhgheaopzh3cE/1DOVGF55vSglIG95qi3GeUV
 PzuQ04eZ0/BBXz58tK7nZAUUbOMBfeaiTfBFkONVYDZf/AJY7+D/m6C
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

spaceball_connect() allocates struct spaceball with kmalloc_obj() and
never sets idx or escape before serio_open() enables the receive
handler. The first bytes received are then stored at data[idx++] with
an uninitialized signed idx, which can write before the buffer.

Allocate the structure with kzalloc_obj() so both fields start at zero.

Found by a static analysis tool.

Fixes: 17dd3f0f7aa7 ("[PATCH] drivers/input/joystick: convert to dynamic input_dev allocation")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/input/joystick/spaceball.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/input/joystick/spaceball.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/input/joystick/spaceball.c b/drivers/input/joystick/spaceball.c
index 1af299a41d13..8f0ab32fc082 100644
--- a/drivers/input/joystick/spaceball.c
+++ b/drivers/input/joystick/spaceball.c
@@ -199,7 +199,7 @@ static int spaceball_connect(struct serio *serio, struct serio_driver *drv)
 	if ((id = serio->id.id) > SPACEBALL_MAX_ID)
 		return -ENODEV;
 
-	spaceball = kmalloc_obj(*spaceball);
+	spaceball = kzalloc_obj(*spaceball);
 	input_dev = input_allocate_device();
 	if (!spaceball || !input_dev)
 		goto fail1;

---
base-commit: 4d9765c05ced135d791044b37822c17e99acfc69
change-id: 20261214-kbug-l2855-b88ff939f6c7

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


