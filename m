Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916561;
	b=2wB90fDjlxA6yedRbNHYUQcvMskhuzQRIJN2kzI2ZFjunxOrR3pZqZExMH4SsxIibUZB
	 a4QPJ5QqB8u+QzIh/a8PQOo0VzSph+1t2Im2HkWW7j56uvP3ZoIcqHK9Q6RN/x1+mOn1t
	 H4FLXell3E0iI7V7AyMFrqvfRC+D4/AHJ2ErChnBcAhdRJ5ZaTjEq7+oapp6NNUQz36Kh
	 mlBa2iqPr8w20B5lffVnxREush87SgNHzItPpeYQLxUsXPBbw9VlobJ0/ep+Tc26Lz7NE
	 zYnVCoSEA7Oy9se0i6fM0tQQAwiQGD8h0/la9e04y85/c2jd0DWf2+gY2SsBTcpxGnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916561;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=iEEzz+w9LbO1KbIpm8uQR0YA3jWbOUqmgYObnkLq3FU=;
	b=SXkXdOO4EbbkBBsKSyODW3qPHfhZAI4i1LuQIF3CKvGLKVU5TFmyXSP8maY+Ru6na7ID
	 RgbEwBLZomsMGtk+Udy14/U4kKyhDVKVWPPjzXEW3GjbbTi2oWgD/Zuins2qxaInTDE8Q
	 DmyYCMQZIjlzp5U50/NYo0D8Dn/l0BBXI7+jFg7VdRGhZtu+ZrUXaiztRtr68nPEUFZ8V
	 SlZeaS0rzYEv+unYgJNlWFdgsqf2+st8wfRzkr/l3QI32Qj26PpRTOSvABH3T14y0MQuq
	 THZdLk4bgWTZ04X663kpUwqJKtpNcn/dz9ztYKkSSXbyrf49ej/5m/zcEwGZy1y9FhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UxYQIvO7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D674606A31A;
	Thu, 10 Dec 2026 15:29:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UxYQIvO7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1DF71F0092B;
	Thu, 10 Dec 2026 15:29:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796916561;
	bh=iEEzz+w9LbO1KbIpm8uQR0YA3jWbOUqmgYObnkLq3FU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UxYQIvO7m21iYed5dZGs6vCUYPd22RbTD+oKSXZVyvtcmFCxk3JT+/9b9utVq9Q7I
	 /A7LI8k2K5hx/vQQYHsZaGZDimppFl+L57FZEFAejCgtpdDk8OQw2bW7ARSxTajZBb
	 UFduoxhQfXUqLiu5G33FtRZI63fm2DV9+H3B1B4/8C1Pd/UEXt5PSKWgexoHmIX38h
	 0f0vDTTWHp4qwT2sIb8DQzzUQyTp2lFpHYzhDxx2+nv8C7TlDbWvard97ky6RhMm1y
	 U9p8+yK36VENA5hTsDb9+0XiQTvW6nmOYeF9RFEMCXn56wcSk0rViZMMqUAHUWRfFl
	 5s/Czxk62WZCw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Griffin Kroah-Hartman <griffin.kroah@fairphone.com>,
	linux-input@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 2/5] Input: aw86927 - use devm_work_autocancel() for haptics play work
Date: Thu, 10 Dec 2026 15:28:30 +0000
Message-ID: <20261210152859.2691009-3-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210152859.2691009-1-lee@kernel.org>
References: <20261210152859.2691009-1-lee@kernel.org>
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

aw86927_probe() initialises haptics->play_work with INIT_WORK() and
relies solely on aw86927_close() to cancel it.  When the input device is
inhibited at unbind time, input_unregister_device() skips
aw86927_close() while evdev flush can still schedule play_work, allowing
aw86927_haptics_play_work() to run after devres frees haptics.

Use devm_work_autocancel() before registering the input device so devres
cancels play_work after input_unregister_device() and before freeing
driver resources.

Fixes: 52e06d564ce6 ("Input: aw86927 - add driver for Awinic AW86927")
Closes: https://sashiko.dev/#/bug/linux-819bee30-4290-430a-b9a3-7dbb99d73505
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/input/misc/aw86927.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/input/misc/aw86927.c b/drivers/input/misc/aw86927.c
index e1b811e183ea..332f9757426b 100644
--- a/drivers/input/misc/aw86927.c
+++ b/drivers/input/misc/aw86927.c
@@ -10,6 +10,7 @@
 #include <linux/bitfield.h>
 #include <linux/bits.h>
 #include <linux/delay.h>
+#include <linux/devm-helpers.h>
 #include <linux/gpio/consumer.h>
 #include <linux/i2c.h>
 #include <linux/interrupt.h>
@@ -827,7 +828,10 @@ static int aw86927_probe(struct i2c_client *client)
 	if (err)
 		return dev_err_probe(haptics->dev, err, "Failed to request threaded irq\n");
 
-	INIT_WORK(&haptics->play_work, aw86927_haptics_play_work);
+	err = devm_work_autocancel(haptics->dev, &haptics->play_work,
+				   aw86927_haptics_play_work);
+	if (err)
+		return err;
 
 	haptics->input_dev->name = "aw86927-haptics";
 	haptics->input_dev->close = aw86927_close;
-- 
2.56.1.987.g2ec0ab4260-goog

