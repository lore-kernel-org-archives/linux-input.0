Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527747;
	b=PBeZSCiaE5owFc4gDPwRvoGzOIKhFDXyZJuKRNityjhx9EAY/TQubNh4KK4rP1cIPCPb
	 1B7GIWox0a15m2jJFdodI/SU3IWPzVNG6O1PM8dVkTNj8MDpC8mADegLE/vqh599Rziws
	 JdIRWJM/eWQTfCc6JNvKyo9aafK8lfj1w4PDug6/osjSGPBwBg+3+LCn8/7zD31rydiLW
	 rcaQuCjY1iLeKngK3CSwUQHYSAhJrjcaZHOCLr0qtPN9eb3M0B9hzIV/21ZyaEoJHd5mh
	 ThnlWCNINDGE2aWqwKqhQZ5WQ1uItZRFxWYoFdU+rQ8yiTruCsDHUwFeFIC4C9RMSdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527747;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=FhAxToL7cAbl+6vzs2uIfSGA8BBdus4fufTxe17NGzo=;
	b=W1h2PegI0t9Gbk8zN55QebVFWFfRatlDk2X1Kk5i2utxkNcCRieU+CnTaK/LyWofIq2Z
	 GaYTxaOAVI3IeYI1wk2mZrm1KHt3LpTlKtbI53CwYqTlDGKIteyesiIGgaMRPGr76j0Qm
	 6Urf321eHsHaBI7zyzyg2kVj/ebGyj+QMIpCDBT7hfefYg4FLrGyxKa0O737b5HdP4w9I
	 cdHzIjgb3qI2IgiWzWixe8dbblXO5Co136+z6dLAyQk9pv3HDuwKN2yt/tAroSFrG1GRy
	 aJ6ddoUeDqyI0s95Tno9RU/1EacPow3RA82MVrAdzwnsY/ekLB+ziXKNbD+U99zeFSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mdpvoimd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BF3B606A333;
	Thu, 17 Dec 2026 17:15:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mdpvoimd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 083CD1F000D9;
	Thu, 17 Dec 2026 17:15:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797527747;
	bh=FhAxToL7cAbl+6vzs2uIfSGA8BBdus4fufTxe17NGzo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mdpvoimdtInfBxsnVZDMAsc9snmBo7Yv4HgqWkee4pj9Y9xqLxzG9IYVBRq3qxIco
	 bdUCEQnmUCDcDDxg19Z4zrIG2vgP+K1HOnD1tMInDQ/wIm81aJaSasQBQ5LhgLUcuk
	 7Z8Y2s94W+C1WeXlUix5x8flkZa0uwxAHR25z+zEK2MdG9DGU1Ajg0OsF3pUWa/jfy
	 pdiVphhXPjibRto6LIAHP2fX9eUNgSo5ZNJidYv+pkjM+UQsVJ0ljjqjmjgR/esDWj
	 bKPJ+xnJMm+Vx3YfdLFFrvormMy294eCITFoceulHr07fMPMjrWtVptVTjmqAJ1XE0
	 jriqyCZi/bwIA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Dan Murphy <dmurphy@ti.com>,
	linux-input@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 4/5] Input: drv2667 - disable haptics work across suspend and resume
Date: Thu, 17 Dec 2026 17:14:45 +0000
Message-ID: <20261217171512.3330867-5-lee@kernel.org>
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

drv2667_suspend() puts the controller into standby and disables its
regulator without stopping haptics->work.  A pending or newly scheduled
work item from ff-memless can therefore run after suspend and issue I2C
register writes while the bus or regulator is suspended.

Disable haptics->work with disable_work_sync() in drv2667_suspend() and
track its disabled state in haptics->work_disabled so resume error paths
keep the work disabled while the regulator is off without unbalancing a
later suspend/resume cycle.  Also leave the regulator enabled on a
failed standby write during suspend, clear DRV2667_GO alongside
DRV2667_STANDBY so a dropped stop work cannot leave continuous playback
latched, and re-schedule haptics->work on suspend rollback or successful
resume if READ_ONCE(haptics->magnitude) is non-zero.

Fixes: 1c24622572d6 ("Input: add support for the DRV2667 haptic driver")
Closes: https://sashiko.dev/#/bug/linux-b8ddefd2-393d-487e-8c76-2dbc5ef46b64
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Track haptics->work_disabled to keep work disabled across resume
   errors without unbalancing enable/disable counts
 - Leave the regulator enabled on failed standby write during suspend,
   clear DRV2667_GO alongside DRV2667_STANDBY, and use
   READ_ONCE()/WRITE_ONCE() on haptics->magnitude when re-scheduling
 - Rebase onto latest linux-next

v1 => v2:
 - Rebase onto linux-next (no functional change)

 drivers/input/misc/drv2667.c | 47 ++++++++++++++++++++++++++++++------
 1 file changed, 39 insertions(+), 8 deletions(-)

diff --git a/drivers/input/misc/drv2667.c b/drivers/input/misc/drv2667.c
index 18cf689d7ef7..6b2ade18ac0c 100644
--- a/drivers/input/misc/drv2667.c
+++ b/drivers/input/misc/drv2667.c
@@ -98,6 +98,7 @@
  * @page: Page number
  * @magnitude: Magnitude of the vibration event
  * @frequency: Frequency of the vibration event
+ * @work_disabled: Tracks whether haptics work is disabled during suspend
 **/
 struct drv2667_data {
 	struct input_dev *input_dev;
@@ -108,6 +109,7 @@ struct drv2667_data {
 	u32 page;
 	u32 magnitude;
 	u32 frequency;
+	bool work_disabled;
 };
 
 static const struct reg_default drv2667_reg_defs[] = {
@@ -182,9 +184,10 @@ static int drv2667_set_waveform_freq(struct drv2667_data *haptics)
 static void drv2667_worker(struct work_struct *work)
 {
 	struct drv2667_data *haptics = container_of(work, struct drv2667_data, work);
+	u32 magnitude = READ_ONCE(haptics->magnitude);
 	int error;
 
-	if (haptics->magnitude) {
+	if (magnitude) {
 		error = regmap_write(haptics->regmap,
 				DRV2667_PAGE, haptics->page);
 		if (error) {
@@ -194,7 +197,7 @@ static void drv2667_worker(struct work_struct *work)
 		}
 
 		error = regmap_write(haptics->regmap, DRV2667_RAM_AMP,
-				haptics->magnitude);
+				magnitude);
 		if (error) {
 			dev_err(&haptics->client->dev,
 				"Failed to set the amplitude: %d\n", error);
@@ -231,11 +234,13 @@ static int drv2667_haptics_play(struct input_dev *input, void *data,
 	struct drv2667_data *haptics = input_get_drvdata(input);
 
 	if (effect->u.rumble.strong_magnitude > 0)
-		haptics->magnitude = effect->u.rumble.strong_magnitude;
+		WRITE_ONCE(haptics->magnitude,
+			   effect->u.rumble.strong_magnitude);
 	else if (effect->u.rumble.weak_magnitude > 0)
-		haptics->magnitude = effect->u.rumble.weak_magnitude;
+		WRITE_ONCE(haptics->magnitude,
+			   effect->u.rumble.weak_magnitude);
 	else
-		haptics->magnitude = 0;
+		WRITE_ONCE(haptics->magnitude, 0);
 
 	schedule_work(&haptics->work);
 
@@ -401,16 +406,29 @@ static int drv2667_probe(struct i2c_client *client)
 static int drv2667_suspend(struct device *dev)
 {
 	struct drv2667_data *haptics = dev_get_drvdata(dev);
+	bool was_disabled;
 	int error;
 
 	guard(mutex)(&haptics->input_dev->mutex);
 
+	was_disabled = haptics->work_disabled;
+	if (!was_disabled) {
+		disable_work_sync(&haptics->work);
+		haptics->work_disabled = true;
+	}
+
 	if (input_device_enabled(haptics->input_dev)) {
 		error = regmap_update_bits(haptics->regmap, DRV2667_CTRL_2,
-					   DRV2667_STANDBY, DRV2667_STANDBY);
+					   DRV2667_STANDBY | DRV2667_GO,
+					   DRV2667_STANDBY);
 		if (error) {
 			dev_err(dev, "Failed to set standby mode\n");
-			regulator_disable(haptics->regulator);
+			if (!was_disabled) {
+				haptics->work_disabled = false;
+				enable_work(&haptics->work);
+				if (READ_ONCE(haptics->magnitude))
+					schedule_work(&haptics->work);
+			}
 			return error;
 		}
 
@@ -420,6 +438,12 @@ static int drv2667_suspend(struct device *dev)
 			regmap_update_bits(haptics->regmap,
 					   DRV2667_CTRL_2,
 					   DRV2667_STANDBY, 0);
+			if (!was_disabled) {
+				haptics->work_disabled = false;
+				enable_work(&haptics->work);
+				if (READ_ONCE(haptics->magnitude))
+					schedule_work(&haptics->work);
+			}
 			return error;
 		}
 	}
@@ -442,14 +466,21 @@ static int drv2667_resume(struct device *dev)
 		}
 
 		error = regmap_update_bits(haptics->regmap, DRV2667_CTRL_2,
-					   DRV2667_STANDBY, 0);
+					   DRV2667_STANDBY | DRV2667_GO, 0);
 		if (error) {
 			dev_err(dev, "Failed to unset standby mode\n");
 			regulator_disable(haptics->regulator);
 			return error;
 		}
+	}
 
+	if (haptics->work_disabled) {
+		haptics->work_disabled = false;
+		enable_work(&haptics->work);
 	}
+	if (input_device_enabled(haptics->input_dev) &&
+	    READ_ONCE(haptics->magnitude))
+		schedule_work(&haptics->work);
 
 	return 0;
 }
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

