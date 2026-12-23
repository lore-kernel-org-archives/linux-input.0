Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798039408;
	b=rWwDCZdnW605kMGuIKAO+hYOjtNoW38djox3JxSD+bmZ5JdtJ/ZMRx7QGJEHZtzlzCxc
	 MloDoT36qyeEa2WI19CiTqHRs0kT8pZi58A2FHWBxXGVoN/xTKtfXB9XfFPFQ0NFeRQsm
	 eQX/evnMchA1Gyv+edI5LLMfGZ/2p9mp0U7Y6RDaqGBXexlx7rKM0jS+v+YFeTldV5okZ
	 in+V5Q0LAKUeV2RNGiLyfEzJWDJag9HZjoteV33c1T4a4/LSxN7w333vsjkKvVLF+Vv1s
	 ZtSv0xgzjGAj9Ixkjk5N1dtq2cwCYQqQ7sYJsnjEDZJDjqnao4lvQ9VoLBWXxw2aV/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798039408;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=2FdODXuIiVeAP22rkpulk2nFhVRSoQdMecchldAJN/g=;
	b=M1lIcITBSaYL5Hb13dWvG5U1vbPI+xhTU+DWEoDF2sW17NZIe4LjjdsrIp79/VGNEPSL
	 CYvMTf4Ipyg2ma92sAC4wbBuWd7Dghn1EDslX8TZy/wGOt+6kkyoP/XPiSKuIi9dueLjy
	 th1FfTo5HdeOibVqXCJXKa1y7gmKUMmt3bNIZD3r9pGHEV58IML2IyhTbDH+lUbxaPRgx
	 fLzUDnxcpASG8CiFR4K4QajX92cV4hRvt4HtNwTHha2LVZLXNcwWPkYC0TsC4EdRADuyp
	 XMgGoc4opmxn58xwj6kGyQ8ssybROYTZHMDp2W5pTS57qNr3zKFeO72TCv51z1Kw6TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j8D1OK+e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B904606A31F;
	Wed, 23 Dec 2026 15:23:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j8D1OK+e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A04341F000E4;
	Wed, 23 Dec 2026 15:23:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798039407;
	bh=2FdODXuIiVeAP22rkpulk2nFhVRSoQdMecchldAJN/g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j8D1OK+eV9sViNcBWjVXhIpnpC8TxI2KMTxSEmn1LHkCMu2rSpa1VUv4X6SrswHag
	 idsrVbjtzgkGUQDWCtwI0MQ/P1n6CJ0cg8eCYrXqHpQhriB0NImUpGkx1sBhNcyafr
	 RWLxo1ST97I1EY3aFViITsfsSr3V2DnlzF78eHFli24yNJHpp1/v6/vF6dKRv14Ik0
	 PKTSAiPIxELLF7maIFW1bGdjKDIKF+FCEW1Sn/3kuA9CaDw5nZbr+MXwB/L+1kSRoD
	 XNdac4M8MPJxOCE9/bn2PZvX/AteFS/gr9Cs6cw56AEE3PhYytGDjgnNdOP6GD4jkb
	 eRC/gCW31UNEA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Dan Murphy <dmurphy@ti.com>,
	linux-input@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4 3/5] Input: drv2665 - disable haptics work across suspend and resume
Date: Wed, 23 Dec 2026 15:22:30 +0000
Message-ID: <20261223152259.2165114-4-lee@kernel.org>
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

drv2665_suspend() puts the device into standby and disables its
regulator without stopping haptics->work.  A pending or timer-scheduled
haptics worker can therefore execute I2C regmap transactions while the
chip is unpowered or the I2C bus is suspended, including when the input
device is inhibited.  Additionally, if entering standby fails during
suspend, drv2665_suspend() previously called regulator_disable() before
returning an error, leaving the regulator unbalanced when resume is
skipped.

Track suspended and work_disabled state under input_dev->mutex.  Call
disable_work_sync() in drv2665_suspend() before entering standby, leave
the regulator enabled if the standby write fails, keep haptics->work
disabled when drv2665_resume() fails to re-power or wake the device,
and skip the standby I2C write in drv2665_close() when already
suspended.

Fixes: 4d10da13467e ("Input: add TI drv2665 haptics driver")
Closes: https://sashiko.dev/#/bug/linux-c1b30f7c-1836-440f-8a6a-75ada49be7d5
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v3 => v4:
 - Track haptics->suspended and haptics->work_disabled under
   input_dev->mutex, keep the regulator enabled on failed standby write,
   keep work disabled across failed resume, and skip standby I2C in
   drv2665_close() when already suspended
 - Rebase onto latest linux-next

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

v1 => v2:
 - Rebase onto linux-next (no functional change)

 drivers/input/misc/drv2665.c | 44 ++++++++++++++++++++++++++++--------
 1 file changed, 35 insertions(+), 9 deletions(-)

diff --git a/drivers/input/misc/drv2665.c b/drivers/input/misc/drv2665.c
index 90407f8797c7..39e4147e4be2 100644
--- a/drivers/input/misc/drv2665.c
+++ b/drivers/input/misc/drv2665.c
@@ -49,6 +49,8 @@
  * @regmap: Register map of the device
  * @work: Work item used to off load the enable/disable of the vibration
  * @regulator: Pointer to the regulator for the IC
+ * @suspended: Tracks whether standby mode and regulator disable are active
+ * @work_disabled: Tracks whether haptics work is disabled during suspend
  */
 struct drv2665_data {
 	struct input_dev *input_dev;
@@ -56,6 +58,8 @@ struct drv2665_data {
 	struct regmap *regmap;
 	struct work_struct work;
 	struct regulator *regulator;
+	bool suspended;
+	bool work_disabled;
 };
 
 /* 8kHz Sine wave to stream to the FIFO */
@@ -117,6 +121,9 @@ static void drv2665_close(struct input_dev *input)
 
 	cancel_work_sync(&haptics->work);
 
+	if (haptics->suspended)
+		return;
+
 	error = regmap_update_bits(haptics->regmap, DRV2665_CTRL_2,
 				   DRV2665_STANDBY, DRV2665_STANDBY);
 	if (error)
@@ -228,12 +235,18 @@ static int drv2665_suspend(struct device *dev)
 
 	guard(mutex)(&haptics->input_dev->mutex);
 
-	if (input_device_enabled(haptics->input_dev)) {
+	if (!haptics->work_disabled) {
+		disable_work_sync(&haptics->work);
+		haptics->work_disabled = true;
+	}
+
+	if (!haptics->suspended && input_device_enabled(haptics->input_dev)) {
 		error = regmap_update_bits(haptics->regmap, DRV2665_CTRL_2,
 					   DRV2665_STANDBY, DRV2665_STANDBY);
 		if (error) {
 			dev_err(dev, "Failed to set standby mode\n");
-			regulator_disable(haptics->regulator);
+			haptics->work_disabled = false;
+			enable_work(&haptics->work);
 			return error;
 		}
 
@@ -243,8 +256,12 @@ static int drv2665_suspend(struct device *dev)
 			regmap_update_bits(haptics->regmap,
 					   DRV2665_CTRL_2,
 					   DRV2665_STANDBY, 0);
+			haptics->work_disabled = false;
+			enable_work(&haptics->work);
 			return error;
 		}
+
+		haptics->suspended = true;
 	}
 
 	return 0;
@@ -257,21 +274,30 @@ static int drv2665_resume(struct device *dev)
 
 	guard(mutex)(&haptics->input_dev->mutex);
 
-	if (input_device_enabled(haptics->input_dev)) {
+	if (haptics->suspended) {
 		error = regulator_enable(haptics->regulator);
 		if (error) {
 			dev_err(dev, "Failed to enable regulator\n");
 			return error;
 		}
 
-		error = regmap_update_bits(haptics->regmap, DRV2665_CTRL_2,
-					   DRV2665_STANDBY, 0);
-		if (error) {
-			dev_err(dev, "Failed to unset standby mode\n");
-			regulator_disable(haptics->regulator);
-			return error;
+		if (input_device_enabled(haptics->input_dev)) {
+			error = regmap_update_bits(haptics->regmap,
+						   DRV2665_CTRL_2,
+						   DRV2665_STANDBY, 0);
+			if (error) {
+				dev_err(dev, "Failed to unset standby mode\n");
+				regulator_disable(haptics->regulator);
+				return error;
+			}
 		}
 
+		haptics->suspended = false;
+	}
+
+	if (haptics->work_disabled) {
+		haptics->work_disabled = false;
+		enable_work(&haptics->work);
 	}
 
 	return 0;
-- 
2.98.0.rc2.307.g244b56dba8-goog

