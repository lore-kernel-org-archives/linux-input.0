Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527734;
	b=v4ygJKgCYT3TrQaL5rUbtd5eZxrHYcyoJjKx79bswjBuuxCUMcB5W9Yxqef7bpa3QOiE
	 /Y1e+yggQ4JXAq2HivuOwvTMpupGCdYKX5l/cE4Wl6yP5HQQ9ZRjiUhkON5gbA7oAX9QJ
	 fbgiMZEmP0HrM777ODalHdsozpcV4N9aCeNciy5+xc4cTb3tbNMtNcHxnsaRGd70t1nIs
	 6uZqKHyGTweXWrFlZ4gzhv1eUvkPp2QN411ZF4+jsWzjOxjPfeVzALLo2xH2ZUb01S6FZ
	 JV9aZDVTr18IX21JhoQVq/HjpmHPWNotGsIz8wsieN+aAQPTy9xg/Dbh6RHXjNDkaEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527734;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/jIUBPspLl1liaFkA1FLbB7fGIwuoo6EdxfpnDnI9P0=;
	b=gk7xqcNxomwJZWWR1O50X/fooF90kC2aOpFb2cIDPsYA8sm5Vdo6/vdvArlNHr5H59ZO
	 uAxagOWeAdEf0ABbVhuD6wYtrPHSm/Wym52OKPSfuHJ6RONm074TafX4upJnyMI0BkZbO
	 cJkIlZ0wpempYbnPYMM785hm0vaoq4qs6O8ae6AYqxRGeqEvulMx9AbJM3gciLj/n3zVW
	 VmADsRBk8/eDcLmzfzyIDQE/efjNakkUE/Mzp8/fxIodun3TTVUlHMvQu8gwNL8IYblqm
	 Qz0rlI0/LXRCInDrjX+ocV/bAuGVjxGds3MYozQRzBtovaPv18KaHtt/iyrUqMjeX9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FNTDQi7i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 079AA606A31D;
	Thu, 17 Dec 2026 17:15:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FNTDQi7i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 927C61F000D9;
	Thu, 17 Dec 2026 17:15:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797527733;
	bh=/jIUBPspLl1liaFkA1FLbB7fGIwuoo6EdxfpnDnI9P0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FNTDQi7iq9zlkhRnMPZrXlYP40vksH5chig4rhZKjwpscGqaiMpCFcInKsIxgiVmo
	 +VpgJH6Nb5F4yIo+VOSy/BgdpyghRH17Myj0H4aTAjPfV5dp4oGKwV5poekQZ1nsl0
	 aLbrdJQT8d7XEWbFI8Av09K6MNmBF9/63tEAywVaC6WJp80hXJl7lc5yjWy9UkvS/5
	 EkHK4LYx9VbiITGnXdmmUHy8R4eMPmEjDwUns4sD8ozxFWuPM9kIr87iMhRf1etqdB
	 T/ppUocBHiMfsTgwtn/Srq9Y66rtBlfoeCjsbvt8ja5EQKtH0YnbwD/Ph/imorGiol
	 KGn3UtgHtWbjQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Griffin Kroah-Hartman <griffin.kroah@fairphone.com>,
	linux-input@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 2/5] Input: aw86927 - cancel play work and stop playback on unbind
Date: Thu, 17 Dec 2026 17:14:43 +0000
Message-ID: <20261217171512.3330867-3-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261217171512.3330867-1-lee@kernel.org>
References: <20261217171512.3330867-1-lee@kernel.org>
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
2.98.0.rc1.278.g4ba0cf19fe-goog

