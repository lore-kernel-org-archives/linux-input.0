Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527740;
	b=UTxi4b354pk74J2vAwQjiqYL50ZaHcMGIF3SUr1wwSD2HlvpW+Ym/sWp/1Wj6uEPHbA/
	 6or+Ugb3QE5fn6JGc5nxe6cZzvBtYQDHLIg3A2MlYyFIJIxp8SGsLSMzd8AxltOAZA4/q
	 AGCd5rkEZIYZdzgx0sqY0L5NKkqVahErwhtDxAUYZgKWjjhq+MCQu7w2Hr4bQLyF6B3uw
	 MG8Wo+vpcMOz2MbFUQiyUDooepduRAk/AVhO+Z562U2u2eYAQrQS7hhSp4X09JvSx7dqC
	 O9n+DOb1igtkdwAMZWfBYK2iwE9YhYgglA2OLRWcQ2R9FAFDnpVVLpZtExcwPT7/aXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527740;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=3A71vwJKpFeYjbwT4tpxLNJT5MXJRJTzWYvtOKAMttc=;
	b=ci1KF6L8mELNxptQlS/mSaXsdwNxt5F65Te0KKzduR1v1i3DtNFzypLB3XYrTlRAJFlR
	 Hkp7C2BHEuZa0mktDW0j/ESRjhMJr1N5Sztmzqxv6BVy/iP3QIxuYpJgqRrnPmEp2kkrV
	 uawMOoz5aVHSkQywGTClavB06fecLMvqBPTUkwiE1O8CW3J5DcWRL01RZJpFD3pJB1xom
	 aeAQYAuCbswaPdeUG7s2moGNID6fo3wuyV0Lfarp3Qw9nmU4qNSxFxcnhwwQ77SghBeNp
	 kE59YHwKDAWSJ0ZH+rG1HjRTN6ynFuM9kZZmzIo5KUYIOyP2AOnPU7BiNXfo8rW+gxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e9uCgKzq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4562606A334;
	Thu, 17 Dec 2026 17:15:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e9uCgKzq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 329BA1F000D9;
	Thu, 17 Dec 2026 17:15:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797527740;
	bh=3A71vwJKpFeYjbwT4tpxLNJT5MXJRJTzWYvtOKAMttc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=e9uCgKzqk0i4cgz7rUt1zz7/eJiUiQXByjm65WHofwb3I/4GX/3hxXKh6aSmJzJrT
	 QhMVetN9GaZjQtaO0bDSF2j9pa4BYLumolaDv6jmbZb5YvFxG4xOwv4lv+nP7L5bII
	 QEAFlHLYhq7NmDMizph8x6FXRjRl4PkDnTuXHtEJWoIvQWP/9t1LqwDGZ8NtIf8J1P
	 kuU6en+8bt3fhfD39o81/sVVVr1aKdgZTL24GNabKd4OqcueHG6Kr3GM1kSAb8erRf
	 411NLqcwUXaXnCoqRtHQdbsr6199vvpCSkp7e6c/YvhSD+p0HgXoRelvr/UvDlm/JY
	 lUTq0Lb8YFcpA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Dan Murphy <dmurphy@ti.com>,
	linux-input@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 3/5] Input: drv2665 - disable haptics work across suspend and resume
Date: Thu, 17 Dec 2026 17:14:44 +0000
Message-ID: <20261217171512.3330867-4-lee@kernel.org>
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

drv2665_suspend() puts the device into standby and disables its
regulator without stopping haptics->work.  A pending or timer-scheduled
haptics worker can therefore execute I2C regmap transactions while the
chip is unpowered or the I2C bus is suspended, including when the input
device is inhibited.

Call disable_work_sync() unconditionally in drv2665_suspend() before
entering standby (re-enabling on suspend error) and call enable_work()
unconditionally in drv2665_resume() so the disable count always remains
balanced across suspend/resume cycles.

Fixes: 4d10da13467e ("Input: add TI drv2665 haptics driver")
Closes: https://sashiko.dev/#/bug/linux-c1b30f7c-1836-440f-8a6a-75ada49be7d5
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

v1 => v2:
 - Rebase onto linux-next (no functional change)

 drivers/input/misc/drv2665.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/input/misc/drv2665.c b/drivers/input/misc/drv2665.c
index 90407f8797c7..3ade96308192 100644
--- a/drivers/input/misc/drv2665.c
+++ b/drivers/input/misc/drv2665.c
@@ -228,12 +228,15 @@ static int drv2665_suspend(struct device *dev)
 
 	guard(mutex)(&haptics->input_dev->mutex);
 
+	disable_work_sync(&haptics->work);
+
 	if (input_device_enabled(haptics->input_dev)) {
 		error = regmap_update_bits(haptics->regmap, DRV2665_CTRL_2,
 					   DRV2665_STANDBY, DRV2665_STANDBY);
 		if (error) {
 			dev_err(dev, "Failed to set standby mode\n");
 			regulator_disable(haptics->regulator);
+			enable_work(&haptics->work);
 			return error;
 		}
 
@@ -243,6 +246,7 @@ static int drv2665_suspend(struct device *dev)
 			regmap_update_bits(haptics->regmap,
 					   DRV2665_CTRL_2,
 					   DRV2665_STANDBY, 0);
+			enable_work(&haptics->work);
 			return error;
 		}
 	}
@@ -253,7 +257,7 @@ static int drv2665_suspend(struct device *dev)
 static int drv2665_resume(struct device *dev)
 {
 	struct drv2665_data *haptics = dev_get_drvdata(dev);
-	int error;
+	int error = 0;
 
 	guard(mutex)(&haptics->input_dev->mutex);
 
@@ -261,7 +265,7 @@ static int drv2665_resume(struct device *dev)
 		error = regulator_enable(haptics->regulator);
 		if (error) {
 			dev_err(dev, "Failed to enable regulator\n");
-			return error;
+			goto out;
 		}
 
 		error = regmap_update_bits(haptics->regmap, DRV2665_CTRL_2,
@@ -269,12 +273,13 @@ static int drv2665_resume(struct device *dev)
 		if (error) {
 			dev_err(dev, "Failed to unset standby mode\n");
 			regulator_disable(haptics->regulator);
-			return error;
+			goto out;
 		}
-
 	}
 
-	return 0;
+out:
+	enable_work(&haptics->work);
+	return error;
 }
 
 static DEFINE_SIMPLE_DEV_PM_OPS(drv2665_pm_ops, drv2665_suspend, drv2665_resume);
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

