Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798039401;
	b=HUcnUOw8YrO/1O8OW6Sl2CB1F0EXRlbNCnUFZotj3BER8ismTzzx8YMnAc75xyTdWIYe
	 BasLMQeeV+8xPAHZgdjPw4z5tVO8vP8cnqkcvzrD0M68TZ08252P/TORT6GOg9tX8b/T0
	 CqOK/W2vX5A5x4t/9sxxFw7tqxYoa0sax/lbuwZSktCdZ1+GJmjgb600/YVEH/6oBtwdn
	 O89hZLqoxjZBCxrTV3+OIGRRB0C+x1MEDxLTUo4XAN5d/4+z8bqha3HPS5FKwZstHHwgH
	 JZy/iwYb1BxM2p/GMz2+3R7Aw/YHeFLWcz/pBLfFhz1UqCZgrdHak37ycDzNY1GFsGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798039401;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=lRsn4YJIHEnTXTUZAMapa1IqMBsFMmKN6gMcN2e0Pp8=;
	b=uWjZJtOXLUn7rmeF4bqm8R+nL5R2ShcuwUudwVrm8TLGdInwqlARb0RbnUz/+px/OzEG
	 lCpYpi6LNbj4VGrcz9y2yvmIK+miFH7MK47GKd1sIkGv7B9rMK4zifX54wiBtfZzNFCMu
	 C2P8H2WZWYng1elgce3QWcf/PFv+jisPTnjof29OrHDu8WtfyIpmJ8DzHKw5jjnKTgrP+
	 GEu+MkCFtSjnsvPZvH29DE0EEPP9SD3k6hbQmMlIxlCQgxa9G/DtBDQSWr27WhZV+4xml
	 pVJVKGCBQ5mO7Meplr6ixU+lB7lH3pPvZoB8BDtP56Uq8TAs6xe9eA4HmAtDAqdvL+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hYL+cnSU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0677B606A681;
	Wed, 23 Dec 2026 15:23:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hYL+cnSU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEE8D1F000D9;
	Wed, 23 Dec 2026 15:23:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798039400;
	bh=lRsn4YJIHEnTXTUZAMapa1IqMBsFMmKN6gMcN2e0Pp8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hYL+cnSUPcwJa0uvRUEV6lQrRYyWD9yktxx9KeHPHchVfYhOtdXxocCH9n+DYpuA/
	 1W82ZaRWoh9eBnKh4rZXL54ynL+0tBFQ9PCt++yMg7usJCjSyk99AImV9InmE7yuPX
	 rrw+TzbujVHPmUzDdTQYICsX8TkLDfrafrMNVF4EEqwSzXC06Jruxg5N50UTxFgTiw
	 /AJ4/HaHNRKeNcBzZc8w3YcmLdxaywXwT0V6z3QSEc5rl/ovDL5TZEE7bzLOJuk0kO
	 mUcTyOF1UnomuzXMtnXzDxUPL9hsrt23KlHUcXrb+cElbyis+9AhFph2yM7tRc7oJi
	 wp8aBoWw2rw6w==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Griffin Kroah-Hartman <griffin.kroah@fairphone.com>,
	linux-input@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4 2/5] Input: aw86927 - cancel play work and stop playback on unbind
Date: Wed, 23 Dec 2026 15:22:29 +0000
Message-ID: <20261223152259.2165114-3-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261223152259.2165114-1-lee@kernel.org>
References: <20261223152259.2165114-1-lee@kernel.org>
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
inhibited at unbind time, input_close_device() skips calling
aw86927_close(), so pending work scheduled by ml_effect_timer() can run
after the devm-allocated driver data and regmap have been freed, or the
actuator can be left vibrating indefinitely if a stop work is cancelled
without halting the hardware.

Register a devres cleanup action immediately before
input_register_device() so that during unbind devres first unregisters
the input device (tearing down ff-memless and its timer), then cancels
play_work synchronously and calls aw86927_stop() while regmap and driver
data are still valid.

Fixes: 52e06d564ce6 ("Input: aw86927 - add driver for Awinic AW86927")
Closes: https://sashiko.dev/#/bug/linux-819bee30-4290-430a-b9a3-7dbb99d73505
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v3 => v4:
 - Rebase onto latest linux-next (no functional change)

v2 => v3:
 - Register a devres action before input_register_device() to cancel
   play_work synchronously and call aw86927_stop() after input/ff-memless
   teardown, instead of devm_work_autocancel()
 - Rebase onto latest linux-next

v1 => v2:
 - Rebase onto linux-next (no functional change)

 drivers/input/misc/aw86927.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/input/misc/aw86927.c b/drivers/input/misc/aw86927.c
index e1b811e183ea..b186ae68a7b4 100644
--- a/drivers/input/misc/aw86927.c
+++ b/drivers/input/misc/aw86927.c
@@ -762,6 +762,14 @@ static int aw86927_detect(struct aw86927_data *haptics)
 	return 0;
 }
 
+static void aw86927_haptics_cleanup(void *data)
+{
+	struct aw86927_data *haptics = data;
+
+	cancel_work_sync(&haptics->play_work);
+	aw86927_stop(haptics);
+}
+
 static int aw86927_probe(struct i2c_client *client)
 {
 	struct aw86927_data *haptics;
@@ -854,6 +862,12 @@ static int aw86927_probe(struct i2c_client *client)
 	if (err)
 		return dev_err_probe(haptics->dev, err, "Failed to init aw86927 sram\n");
 
+	err = devm_add_action_or_reset(haptics->dev, aw86927_haptics_cleanup,
+				       haptics);
+	if (err)
+		return dev_err_probe(haptics->dev, err,
+				     "Failed to add cleanup action\n");
+
 	err = input_register_device(haptics->input_dev);
 	if (err)
 		return dev_err_probe(haptics->dev, err, "Failed to register input device\n");
-- 
2.98.0.rc2.307.g244b56dba8-goog

