Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798039415;
	b=bSp/mjctj2YK8zhkNdYvh5sKVMGXUAu5siMVP/E3KZRwWBECiCBzXzTa1bTCLkLmPphA
	 bYHOXkD2cu6ALAKqZm52t1NEv8W4RFsF6y+MzVRyymOrrDRysC3dga820W/5KcepR4Udu
	 4K7AZuNKc3uvjiIh0EpnhfqkXs+Uzgfwhkj7fDdT4WKZwCtqfCrXjj4DJoTVFnB3ImaD1
	 f7kg0ZyZd86qdeMnzq5ShWstR05oBbqVKQRsvmdt6015NmAYfZzsKv5tJX1HD4dQQsI0d
	 PIoeeFC5uXOajcMq6XiWHFxsytR9Q0ktE1ie5HU+AxXMd5uenkNCVfhpR0R5Vn7Uwng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798039415;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=b3ZrsHeTWsYfk7tte7x2QTaBuq7kxthf62seY/Bjvrk=;
	b=YZEZjQXxPuFeYCRg+eeW8WM/2nGslxaefwEJnnN3KDJLpWmdaoqx2I61kf0tsCaXuPM9
	 mzk3VoMGdZXKK793NIwv6M/XsbZtgu1GYBTkvxsZ6CRFKMhibI0muknkeCMrIm418+Ggb
	 EsdHUHX7BehX9sKg1vA0pCUpfOAsBzqeHtouVTFIjGnOo2CX0SxPfCFAmT+ZVZrCpPL8f
	 8NPpzjhcuR0xZL1dq1j6qwmcn6EMLdWnrc6iFgL6DsjjdbZQSW3dKn4YuZRizgrF0DLLD
	 yL1C+MF7GFPK1teAyAeA5m3krbHtJXEHrMSrDT9s9UQaRnyaPlcIdoIM9GHK4EaK+1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MIhd1H9K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3250606A333;
	Wed, 23 Dec 2026 15:23:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MIhd1H9K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 522A01F000D9;
	Wed, 23 Dec 2026 15:23:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798039414;
	bh=b3ZrsHeTWsYfk7tte7x2QTaBuq7kxthf62seY/Bjvrk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MIhd1H9KvnBbhAsh+gU+WlFJhAXBet2ohK4sFkStorFqGcjsOxx/VA0Yw9QPAacBi
	 BJlCAn3dNVQxIhuO95qU68oSE4dTmB4pemvgMIroHR/pfFKtHOq0UZnW2BUQCGHTEt
	 XgniTIBfncTqRI1q1BGHdcPc0fDtm/Xmc63+xmY4577hcykZrNyf8JCK0UJKYczV4C
	 ZHoP5xXTtlicjfi7UrydPhVh59xDPSV33zv3Xx7iQxygsc2Iy3L5+p2n9jsMzbGf4F
	 KljMPihDb3h+Bcz/2OizU7yRYwg1fueByiZJPQsyEpBZciqGE9snuVmOfVZbtLf6TL
	 PFF8fVyUhHT9Q==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Dan Murphy <dmurphy@ti.com>,
	linux-input@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4 4/5] Input: drv2667 - disable haptics work across suspend and resume
Date: Wed, 23 Dec 2026 15:22:31 +0000
Message-ID: <20261223152259.2165114-5-lee@kernel.org>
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

drv2667_suspend() puts the device into standby and disables its
regulator without stopping haptics->work.  A pending or timer-scheduled
haptics worker can therefore execute I2C regmap transactions while the
chip is unpowered or the I2C bus is suspended, including when the input
device is inhibited.  Additionally, if entering standby fails during
suspend, drv2667_suspend() previously called regulator_disable() before
returning an error, leaving the regulator unbalanced when resume is
skipped.

Track suspended and work_disabled state under input_dev->mutex.  Call
disable_work_sync() in drv2667_suspend() before clearing DRV2667_GO and
entering standby, rescheduling haptics->work on suspend error rollback
when the input device is enabled so a pending stop request still clears
DRV2667_GO, and avoid touching the regulator or I2C registers when
already suspended after a failed resume.  In drv2667_resume(),
re-enable the regulator whenever haptics->suspended is set before
re-enabling haptics->work and replaying any non-zero magnitude.  Skip
the standby I2C write in drv2667_close() when haptics->suspended is
set.

Fixes: 1c24622572d6 ("Input: add support for the DRV2667 haptic driver")
Closes: https://sashiko.dev/#/bug/linux-c0834647-8485-49fd-a583-3b278ccfb446
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v3 => v4:
 - Track haptics->suspended alongside haptics->work_disabled to keep
   standby and regulator state balanced across failed resume,
   close-while-suspended, and subsequent suspend cycles
 - Clear DRV2667_GO and enter standby even when inhibited, and
   reschedule haptics->work on suspend rollback only when
   input_device_enabled() is true
 - Rebase onto latest linux-next

v2 => v3:
 - Track haptics->work_disabled to keep work disabled across resume
   errors without unbalancing enable/disable counts
 - Leave the regulator enabled on failed standby write during suspend,
   clear DRV2667_GO alongside DRV2667_STANDBY, and use
   READ_ONCE()/WRITE_ONCE() on haptics->magnitude when re-scheduling
 - Rebase onto latest linux-next

v1 => v2:
 - Rebase onto linux-next (no functional change)

 drivers/input/misc/drv2667.c | 83 ++++++++++++++++++++++++++----------
 1 file changed, 61 insertions(+), 22 deletions(-)

diff --git a/drivers/input/misc/drv2667.c b/drivers/input/misc/drv2667.c
index 18cf689d7ef7..4c3e1a17d913 100644
--- a/drivers/input/misc/drv2667.c
+++ b/drivers/input/misc/drv2667.c
@@ -98,6 +98,8 @@
  * @page: Page number
  * @magnitude: Magnitude of the vibration event
  * @frequency: Frequency of the vibration event
+ * @suspended: Tracks whether standby mode and regulator disable are active
+ * @work_disabled: Tracks whether haptics work is disabled during suspend
 **/
 struct drv2667_data {
 	struct input_dev *input_dev;
@@ -108,6 +110,8 @@ struct drv2667_data {
 	u32 page;
 	u32 magnitude;
 	u32 frequency;
+	bool suspended;
+	bool work_disabled;
 };
 
 static const struct reg_default drv2667_reg_defs[] = {
@@ -182,9 +186,10 @@ static int drv2667_set_waveform_freq(struct drv2667_data *haptics)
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
@@ -194,7 +199,7 @@ static void drv2667_worker(struct work_struct *work)
 		}
 
 		error = regmap_write(haptics->regmap, DRV2667_RAM_AMP,
-				haptics->magnitude);
+				magnitude);
 		if (error) {
 			dev_err(&haptics->client->dev,
 				"Failed to set the amplitude: %d\n", error);
@@ -231,11 +236,13 @@ static int drv2667_haptics_play(struct input_dev *input, void *data,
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
 
@@ -249,6 +256,9 @@ static void drv2667_close(struct input_dev *input)
 
 	cancel_work_sync(&haptics->work);
 
+	if (haptics->suspended)
+		return;
+
 	error = regmap_update_bits(haptics->regmap, DRV2667_CTRL_2,
 				   DRV2667_STANDBY, DRV2667_STANDBY);
 	if (error)
@@ -405,22 +415,38 @@ static int drv2667_suspend(struct device *dev)
 
 	guard(mutex)(&haptics->input_dev->mutex);
 
-	if (input_device_enabled(haptics->input_dev)) {
+	if (!haptics->work_disabled) {
+		disable_work_sync(&haptics->work);
+		haptics->work_disabled = true;
+	}
+
+	if (!haptics->suspended) {
 		error = regmap_update_bits(haptics->regmap, DRV2667_CTRL_2,
-					   DRV2667_STANDBY, DRV2667_STANDBY);
+					   DRV2667_STANDBY | DRV2667_GO,
+					   DRV2667_STANDBY);
 		if (error) {
 			dev_err(dev, "Failed to set standby mode\n");
-			regulator_disable(haptics->regulator);
+			haptics->work_disabled = false;
+			enable_work(&haptics->work);
+			if (input_device_enabled(haptics->input_dev))
+				schedule_work(&haptics->work);
 			return error;
 		}
 
-		error = regulator_disable(haptics->regulator);
-		if (error) {
-			dev_err(dev, "Failed to disable regulator\n");
-			regmap_update_bits(haptics->regmap,
-					   DRV2667_CTRL_2,
-					   DRV2667_STANDBY, 0);
-			return error;
+		if (input_device_enabled(haptics->input_dev)) {
+			error = regulator_disable(haptics->regulator);
+			if (error) {
+				dev_err(dev, "Failed to disable regulator\n");
+				regmap_update_bits(haptics->regmap,
+						   DRV2667_CTRL_2,
+						   DRV2667_STANDBY, 0);
+				haptics->work_disabled = false;
+				enable_work(&haptics->work);
+				schedule_work(&haptics->work);
+				return error;
+			}
+
+			haptics->suspended = true;
 		}
 	}
 
@@ -434,23 +460,36 @@ static int drv2667_resume(struct device *dev)
 
 	guard(mutex)(&haptics->input_dev->mutex);
 
-	if (input_device_enabled(haptics->input_dev)) {
+	if (haptics->suspended) {
 		error = regulator_enable(haptics->regulator);
 		if (error) {
 			dev_err(dev, "Failed to enable regulator\n");
 			return error;
 		}
 
-		error = regmap_update_bits(haptics->regmap, DRV2667_CTRL_2,
-					   DRV2667_STANDBY, 0);
-		if (error) {
-			dev_err(dev, "Failed to unset standby mode\n");
-			regulator_disable(haptics->regulator);
-			return error;
+		if (input_device_enabled(haptics->input_dev)) {
+			error = regmap_update_bits(haptics->regmap,
+						   DRV2667_CTRL_2,
+						   DRV2667_STANDBY | DRV2667_GO,
+						   0);
+			if (error) {
+				dev_err(dev, "Failed to unset standby mode\n");
+				regulator_disable(haptics->regulator);
+				return error;
+			}
 		}
 
+		haptics->suspended = false;
 	}
 
+	if (haptics->work_disabled) {
+		haptics->work_disabled = false;
+		enable_work(&haptics->work);
+	}
+	if (input_device_enabled(haptics->input_dev) &&
+	    READ_ONCE(haptics->magnitude))
+		schedule_work(&haptics->work);
+
 	return 0;
 }
 
-- 
2.98.0.rc2.307.g244b56dba8-goog

